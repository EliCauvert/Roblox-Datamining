! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "78f3732192e507808d237926dad76f40e04fdd96"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "7f1ed17f-d195-4e1f-9a1b-6170719a126b", e._sentryDebugIdIdentifier = "sentry-dbid-7f1ed17f-d195-4e1f-9a1b-6170719a126b")
    } catch (e) {}
}(),
function() {
    var e = {
            199: function(e, t, n) {
                var r, i, a = n(844);
                r = this, i = function(e, t) {
                    "use strict";

                    function n(e, t) {
                        var n = Object.keys(e);
                        if (Object.getOwnPropertySymbols) {
                            var r = Object.getOwnPropertySymbols(e);
                            t && (r = r.filter(function(t) {
                                return Object.getOwnPropertyDescriptor(e, t).enumerable
                            })), n.push.apply(n, r)
                        }
                        return n
                    }

                    function r(e) {
                        for (var t = 1; t < arguments.length; t++) {
                            var r = null != arguments[t] ? arguments[t] : {};
                            t % 2 ? n(Object(r), !0).forEach(function(t) {
                                a(e, t, r[t])
                            }) : Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(r)) : n(Object(r)).forEach(function(t) {
                                Object.defineProperty(e, t, Object.getOwnPropertyDescriptor(r, t))
                            })
                        }
                        return e
                    }

                    function i(e) {
                        return (i = "function" == typeof Symbol && "symbol" == typeof Symbol.iterator ? function(e) {
                            return typeof e
                        } : function(e) {
                            return e && "function" == typeof Symbol && e.constructor === Symbol && e !== Symbol.prototype ? "symbol" : typeof e
                        })(e)
                    }

                    function a(e, t, n) {
                        return t in e ? Object.defineProperty(e, t, {
                            value: n,
                            enumerable: !0,
                            configurable: !0,
                            writable: !0
                        }) : e[t] = n, e
                    }

                    function o(e, t) {
                        return function(e) {
                            if (Array.isArray(e)) return e
                        }(e) || function(e, t) {
                            var n, r, i = e && ("u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"]);
                            if (null != i) {
                                var a = [],
                                    o = !0,
                                    s = !1;
                                try {
                                    for (i = i.call(e); !(o = (n = i.next()).done) && (a.push(n.value), !t || a.length !== t); o = !0);
                                } catch (e) {
                                    s = !0, r = e
                                } finally {
                                    try {
                                        o || null == i.return || i.return()
                                    } finally {
                                        if (s) throw r
                                    }
                                }
                                return a
                            }
                        }(e, t) || function(e, t) {
                            if (e) {
                                if ("string" == typeof e) return s(e, t);
                                var n = Object.prototype.toString.call(e).slice(8, -1);
                                if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(e);
                                if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return s(e, t)
                            }
                        }(e, t) || function() {
                            throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                        }()
                    }

                    function s(e, t) {
                        (null == t || t > e.length) && (t = e.length);
                        for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                        return r
                    }
                    var u, c, l, d, p, f = {
                        exports: {}
                    };
                    f.exports = (function() {
                        if (p) return d;
                        p = 1;
                        var e = l ? c : (l = 1, c = "SECRET_DO_NOT_PASS_THIS_OR_YOU_WILL_BE_FIRED");

                        function t() {}

                        function n() {}
                        return n.resetWarningCache = t, d = function() {
                            function r(t, n, r, i, a, o) {
                                if (o !== e) {
                                    var s = Error("Calling PropTypes validators directly is not supported by the `prop-types` package. Use PropTypes.checkPropTypes() to call them. Read more at http://fb.me/use-check-prop-types");
                                    throw s.name = "Invariant Violation", s
                                }
                            }

                            function i() {
                                return r
                            }
                            r.isRequired = r;
                            var a = {
                                array: r,
                                bool: r,
                                func: r,
                                number: r,
                                object: r,
                                string: r,
                                symbol: r,
                                any: r,
                                arrayOf: i,
                                element: r,
                                elementType: r,
                                instanceOf: i,
                                node: r,
                                objectOf: i,
                                oneOf: i,
                                oneOfType: i,
                                shape: i,
                                exact: i,
                                checkPropTypes: n,
                                resetWarningCache: t
                            };
                            return a.PropTypes = a, a
                        }
                    })()();
                    var h = (u = f.exports) && u.__esModule && Object.prototype.hasOwnProperty.call(u, "default") ? u.default : u,
                        m = function(e, n, r) {
                            var i = !!r,
                                a = t.useRef(r);
                            t.useEffect(function() {
                                a.current = r
                            }, [r]), t.useEffect(function() {
                                if (!i || !e) return function() {};
                                var t = function() {
                                    a.current && a.current.apply(a, arguments)
                                };
                                return e.on(n, t),
                                    function() {
                                        e.off(n, t)
                                    }
                            }, [i, n, e, a])
                        },
                        v = function(e) {
                            var n = t.useRef(e);
                            return t.useEffect(function() {
                                n.current = e
                            }, [e]), n.current
                        },
                        b = function(e) {
                            return null !== e && "object" === i(e)
                        },
                        g = "[object Object]",
                        y = function e(t, n) {
                            if (!b(t) || !b(n)) return t === n;
                            var r = Array.isArray(t);
                            if (r !== Array.isArray(n)) return !1;
                            var i = Object.prototype.toString.call(t) === g;
                            if (i !== (Object.prototype.toString.call(n) === g)) return !1;
                            if (!i && !r) return t === n;
                            var a = Object.keys(t),
                                o = Object.keys(n);
                            if (a.length !== o.length) return !1;
                            for (var s = {}, u = 0; u < a.length; u += 1) s[a[u]] = !0;
                            for (var c = 0; c < o.length; c += 1) s[o[c]] = !0;
                            var l = Object.keys(s);
                            return l.length === a.length && l.every(function(r) {
                                return e(t[r], n[r])
                            })
                        },
                        w = function(e, t, n) {
                            return b(e) ? Object.keys(e).reduce(function(i, o) {
                                var s = !b(t) || !y(e[o], t[o]);
                                return n.includes(o) ? (s && console.warn("Unsupported prop change: options.".concat(o, " is not a mutable property.")), i) : s ? r(r({}, i || {}), {}, a({}, o, e[o])) : i
                            }, null) : null
                        },
                        E = "Invalid prop `stripe` supplied to `Elements`. We recommend using the `loadStripe` utility from `@stripe/stripe-js`. See https://stripe.com/docs/stripe-js/react#elements-props-stripe for details.",
                        P = function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : E;
                            if (null === e || b(e) && "function" == typeof e.elements && "function" == typeof e.createToken && "function" == typeof e.createPaymentMethod && "function" == typeof e.confirmCardPayment) return e;
                            throw Error(t)
                        },
                        S = function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : E;
                            if (b(e) && "function" == typeof e.then) return {
                                tag: "async",
                                stripePromise: Promise.resolve(e).then(function(e) {
                                    return P(e, t)
                                })
                            };
                            var n = P(e, t);
                            return null === n ? {
                                tag: "empty"
                            } : {
                                tag: "sync",
                                stripe: n
                            }
                        },
                        x = function(e) {
                            e && e._registerWrapper && e.registerAppInfo && (e._registerWrapper({
                                name: "react-stripe-js",
                                version: "2.8.1"
                            }), e.registerAppInfo({
                                name: "react-stripe-js",
                                version: "2.8.1",
                                url: "https://stripe.com/docs/stripe-js/react"
                            }))
                        },
                        T = t.createContext(null);
                    T.displayName = "ElementsContext";
                    var C = function(e, t) {
                            if (!e) throw Error("Could not find Elements context; You need to wrap the part of your app that ".concat(t, " in an <Elements> provider."));
                            return e
                        },
                        N = function(e) {
                            var n = e.stripe,
                                r = e.options,
                                i = e.children,
                                a = t.useMemo(function() {
                                    return S(n)
                                }, [n]),
                                s = o(t.useState(function() {
                                    return {
                                        stripe: "sync" === a.tag ? a.stripe : null,
                                        elements: "sync" === a.tag ? a.stripe.elements(r) : null
                                    }
                                }), 2),
                                u = s[0],
                                c = s[1];
                            t.useEffect(function() {
                                var e = !0,
                                    t = function(e) {
                                        c(function(t) {
                                            return t.stripe ? t : {
                                                stripe: e,
                                                elements: e.elements(r)
                                            }
                                        })
                                    };
                                return "async" !== a.tag || u.stripe ? "sync" !== a.tag || u.stripe || t(a.stripe) : a.stripePromise.then(function(n) {
                                        n && e && t(n)
                                    }),
                                    function() {
                                        e = !1
                                    }
                            }, [a, u, r]);
                            var l = v(n);
                            t.useEffect(function() {
                                null !== l && l !== n && console.warn("Unsupported prop change on Elements: You cannot change the `stripe` prop after setting it.")
                            }, [l, n]);
                            var d = v(r);
                            return t.useEffect(function() {
                                if (u.elements) {
                                    var e = w(r, d, ["clientSecret", "fonts"]);
                                    e && u.elements.update(e)
                                }
                            }, [r, d, u.elements]), t.useEffect(function() {
                                x(u.stripe)
                            }, [u.stripe]), t.createElement(T.Provider, {
                                value: u
                            }, i)
                        };
                    N.propTypes = {
                        stripe: h.any,
                        options: h.object
                    };
                    var I = function(e) {
                            return C(t.useContext(T), e)
                        },
                        k = function(e) {
                            return (0, e.children)(I("mounts <ElementsConsumer>"))
                        };
                    k.propTypes = {
                        children: h.func.isRequired
                    };
                    var D = ["on", "session"],
                        A = t.createContext(null);
                    A.displayName = "CustomCheckoutSdkContext";
                    var R = function(e, t) {
                            if (!e) throw Error("Could not find CustomCheckoutProvider context; You need to wrap the part of your app that ".concat(t, " in an <CustomCheckoutProvider> provider."));
                            return e
                        },
                        M = t.createContext(null);
                    M.displayName = "CustomCheckoutContext";
                    var _ = function(e, t) {
                            if (!e) return null;
                            e.on, e.session;
                            var n = function(e, t) {
                                if (null == e) return {};
                                var n, r, i = function(e, t) {
                                    if (null == e) return {};
                                    var n, r, i = {},
                                        a = Object.keys(e);
                                    for (r = 0; r < a.length; r++) n = a[r], t.indexOf(n) >= 0 || (i[n] = e[n]);
                                    return i
                                }(e, t);
                                if (Object.getOwnPropertySymbols) {
                                    var a = Object.getOwnPropertySymbols(e);
                                    for (r = 0; r < a.length; r++) n = a[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n])
                                }
                                return i
                            }(e, D);
                            return t ? r(r({}, n), t) : r(r({}, n), e.session())
                        },
                        O = function(e) {
                            var n = e.stripe,
                                r = e.options,
                                i = e.children,
                                a = t.useMemo(function() {
                                    return S(n, "Invalid prop `stripe` supplied to `CustomCheckoutProvider`. We recommend using the `loadStripe` utility from `@stripe/stripe-js`. See https://stripe.com/docs/stripe-js/react#elements-props-stripe for details.")
                                }, [n]),
                                s = o(t.useState(null), 2),
                                u = s[0],
                                c = s[1],
                                l = o(t.useState(function() {
                                    return {
                                        stripe: "sync" === a.tag ? a.stripe : null,
                                        customCheckoutSdk: null
                                    }
                                }), 2),
                                d = l[0],
                                p = l[1],
                                f = function(e, t) {
                                    p(function(n) {
                                        return n.stripe && n.customCheckoutSdk ? n : {
                                            stripe: e,
                                            customCheckoutSdk: t
                                        }
                                    })
                                },
                                h = t.useRef(!1);
                            t.useEffect(function() {
                                var e = !0;
                                return "async" !== a.tag || d.stripe ? "sync" === a.tag && a.stripe && !h.current && (h.current = !0, a.stripe.initCustomCheckout(r).then(function(e) {
                                        e && (f(a.stripe, e), e.on("change", c))
                                    })) : a.stripePromise.then(function(t) {
                                        t && e && !h.current && (h.current = !0, t.initCustomCheckout(r).then(function(e) {
                                            e && (f(t, e), e.on("change", c))
                                        }))
                                    }),
                                    function() {
                                        e = !1
                                    }
                            }, [a, d, r, c]);
                            var m = v(n);
                            t.useEffect(function() {
                                null !== m && m !== n && console.warn("Unsupported prop change on CustomCheckoutProvider: You cannot change the `stripe` prop after setting it.")
                            }, [m, n]);
                            var g = v(r);
                            t.useEffect(function() {
                                if (d.customCheckoutSdk) {
                                    !r.clientSecret || b(g) || y(r.clientSecret, g.clientSecret) || console.warn("Unsupported prop change: options.client_secret is not a mutable property.");
                                    var e, t, n = null == g || null == (e = g.elementsOptions) ? void 0 : e.appearance,
                                        i = null == r || null == (t = r.elementsOptions) ? void 0 : t.appearance;
                                    i && !y(i, n) && d.customCheckoutSdk.changeAppearance(i)
                                }
                            }, [r, g, d.customCheckoutSdk]), t.useEffect(function() {
                                x(d.stripe)
                            }, [d.stripe]);
                            var w = t.useMemo(function() {
                                return _(d.customCheckoutSdk, u)
                            }, [d.customCheckoutSdk, u]);
                            return d.customCheckoutSdk ? t.createElement(A.Provider, {
                                value: d
                            }, t.createElement(M.Provider, {
                                value: w
                            }, i)) : null
                        };
                    O.propTypes = {
                        stripe: h.any,
                        options: h.shape({
                            clientSecret: h.string.isRequired,
                            elementsOptions: h.object
                        }).isRequired
                    };
                    var L = function(e) {
                            var n = t.useContext(A),
                                r = t.useContext(T);
                            if (n && r) throw Error("You cannot wrap the part of your app that ".concat(e, " in both <CustomCheckoutProvider> and <Elements> providers."));
                            return n ? R(n, e) : C(r, e)
                        },
                        j = function(e, n) {
                            var r = "".concat(e.charAt(0).toUpperCase() + e.slice(1), "Element"),
                                i = n ? function(e) {
                                    L("mounts <".concat(r, ">"));
                                    var n = e.id,
                                        i = e.className;
                                    return t.createElement("div", {
                                        id: n,
                                        className: i
                                    })
                                } : function(n) {
                                    var i, a = n.id,
                                        s = n.className,
                                        u = n.options,
                                        c = void 0 === u ? {} : u,
                                        l = n.onBlur,
                                        d = n.onFocus,
                                        p = n.onReady,
                                        f = n.onChange,
                                        h = n.onEscape,
                                        b = n.onClick,
                                        g = n.onLoadError,
                                        y = n.onLoaderStart,
                                        E = n.onNetworksChange,
                                        P = n.onConfirm,
                                        S = n.onCancel,
                                        x = n.onShippingAddressChange,
                                        T = n.onShippingRateChange,
                                        C = L("mounts <".concat(r, ">")),
                                        N = "elements" in C ? C.elements : null,
                                        I = "customCheckoutSdk" in C ? C.customCheckoutSdk : null,
                                        k = o(t.useState(null), 2),
                                        D = k[0],
                                        A = k[1],
                                        R = t.useRef(null),
                                        M = t.useRef(null);
                                    m(D, "blur", l), m(D, "focus", d), m(D, "escape", h), m(D, "click", b), m(D, "loaderror", g), m(D, "loaderstart", y), m(D, "networkschange", E), m(D, "confirm", P), m(D, "cancel", S), m(D, "shippingaddresschange", x), m(D, "shippingratechange", T), m(D, "change", f), p && (i = "expressCheckout" === e ? p : function() {
                                        p(D)
                                    }), m(D, "ready", i), t.useLayoutEffect(function() {
                                        if (null === R.current && null !== M.current && (N || I)) {
                                            var t = null;
                                            I ? t = I.createElement(e, c) : N && (t = N.create(e, c)), R.current = t, A(t), t && t.mount(M.current)
                                        }
                                    }, [N, I, c]);
                                    var _ = v(c);
                                    return t.useEffect(function() {
                                        if (R.current) {
                                            var e = w(c, _, ["paymentRequest"]);
                                            e && "update" in R.current && R.current.update(e)
                                        }
                                    }, [c, _]), t.useLayoutEffect(function() {
                                        return function() {
                                            if (R.current && "function" == typeof R.current.destroy) try {
                                                R.current.destroy(), R.current = null
                                            } catch (e) {}
                                        }
                                    }, []), t.createElement("div", {
                                        id: a,
                                        className: s,
                                        ref: M
                                    })
                                };
                            return i.propTypes = {
                                id: h.string,
                                className: h.string,
                                onChange: h.func,
                                onBlur: h.func,
                                onFocus: h.func,
                                onReady: h.func,
                                onEscape: h.func,
                                onClick: h.func,
                                onLoadError: h.func,
                                onLoaderStart: h.func,
                                onNetworksChange: h.func,
                                onConfirm: h.func,
                                onCancel: h.func,
                                onShippingAddressChange: h.func,
                                onShippingRateChange: h.func,
                                options: h.object
                            }, i.displayName = r, i.__elementType = e, i
                        },
                        U = "u" < typeof window,
                        B = t.createContext(null);
                    B.displayName = "EmbeddedCheckoutProviderContext";
                    var H = function() {
                            var e = t.useContext(B);
                            if (!e) throw Error("<EmbeddedCheckout> must be used within <EmbeddedCheckoutProvider>");
                            return e
                        },
                        F = U ? function(e) {
                            var n = e.id,
                                r = e.className;
                            return H(), t.createElement("div", {
                                id: n,
                                className: r
                            })
                        } : function(e) {
                            var n = e.id,
                                r = e.className,
                                i = H().embeddedCheckout,
                                a = t.useRef(!1),
                                o = t.useRef(null);
                            return t.useLayoutEffect(function() {
                                return !a.current && i && null !== o.current && (i.mount(o.current), a.current = !0),
                                    function() {
                                        if (a.current && i) try {
                                            i.unmount(), a.current = !1
                                        } catch (e) {}
                                    }
                            }, [i]), t.createElement("div", {
                                ref: o,
                                id: n,
                                className: r
                            })
                        },
                        V = j("auBankAccount", U),
                        G = j("card", U),
                        q = j("cardNumber", U),
                        z = j("cardExpiry", U),
                        Y = j("cardCvc", U),
                        K = j("fpxBank", U),
                        W = j("iban", U),
                        X = j("idealBank", U),
                        Q = j("p24Bank", U),
                        Z = j("epsBank", U),
                        J = j("payment", U),
                        $ = j("expressCheckout", U),
                        ee = j("currencySelector", U),
                        et = j("paymentRequestButton", U),
                        en = j("linkAuthentication", U),
                        er = j("address", U),
                        ei = j("shippingAddress", U),
                        ea = j("paymentMethodMessaging", U),
                        eo = j("affirmMessage", U),
                        es = j("afterpayClearpayMessage", U);
                    e.AddressElement = er, e.AffirmMessageElement = eo, e.AfterpayClearpayMessageElement = es, e.AuBankAccountElement = V, e.CardCvcElement = Y, e.CardElement = G, e.CardExpiryElement = z, e.CardNumberElement = q, e.CurrencySelectorElement = ee, e.CustomCheckoutProvider = O, e.Elements = N, e.ElementsConsumer = k, e.EmbeddedCheckout = F, e.EmbeddedCheckoutProvider = function(e) {
                        var n = e.stripe,
                            r = e.options,
                            i = e.children,
                            a = t.useMemo(function() {
                                return S(n, "Invalid prop `stripe` supplied to `EmbeddedCheckoutProvider`. We recommend using the `loadStripe` utility from `@stripe/stripe-js`. See https://stripe.com/docs/stripe-js/react#elements-props-stripe for details.")
                            }, [n]),
                            s = t.useRef(null),
                            u = t.useRef(null),
                            c = o(t.useState({
                                embeddedCheckout: null
                            }), 2),
                            l = c[0],
                            d = c[1];
                        t.useEffect(function() {
                            if (!u.current && !s.current) {
                                var e = function(e) {
                                    u.current || s.current || (u.current = e, s.current = u.current.initEmbeddedCheckout(r).then(function(e) {
                                        d({
                                            embeddedCheckout: e
                                        })
                                    }))
                                };
                                "async" === a.tag && !u.current && (r.clientSecret || r.fetchClientSecret) ? a.stripePromise.then(function(t) {
                                    t && e(t)
                                }) : "sync" === a.tag && !u.current && (r.clientSecret || r.fetchClientSecret) && e(a.stripe)
                            }
                        }, [a, r, l, u]), t.useEffect(function() {
                            return function() {
                                l.embeddedCheckout ? (s.current = null, l.embeddedCheckout.destroy()) : s.current && s.current.then(function() {
                                    s.current = null, l.embeddedCheckout && l.embeddedCheckout.destroy()
                                })
                            }
                        }, [l.embeddedCheckout]), t.useEffect(function() {
                            x(u)
                        }, [u]);
                        var p = v(n);
                        t.useEffect(function() {
                            null !== p && p !== n && console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot change the `stripe` prop after setting it.")
                        }, [p, n]);
                        var f = v(r);
                        return t.useEffect(function() {
                            if (null != f) {
                                if (null == r) return void console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot unset options after setting them.");
                                void 0 === r.clientSecret && void 0 === r.fetchClientSecret && console.warn("Invalid props passed to EmbeddedCheckoutProvider: You must provide one of either `options.fetchClientSecret` or `options.clientSecret`."), null != f.clientSecret && r.clientSecret !== f.clientSecret && console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot change the client secret after setting it. Unmount and create a new instance of EmbeddedCheckoutProvider instead."), null != f.fetchClientSecret && r.fetchClientSecret !== f.fetchClientSecret && console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot change fetchClientSecret after setting it. Unmount and create a new instance of EmbeddedCheckoutProvider instead."), null != f.onComplete && r.onComplete !== f.onComplete && console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot change the onComplete option after setting it."), null != f.onShippingDetailsChange && r.onShippingDetailsChange !== f.onShippingDetailsChange && console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot change the onShippingDetailsChange option after setting it."), null != f.onLineItemsChange && r.onLineItemsChange !== f.onLineItemsChange && console.warn("Unsupported prop change on EmbeddedCheckoutProvider: You cannot change the onLineItemsChange option after setting it.")
                            }
                        }, [f, r]), t.createElement(B.Provider, {
                            value: l
                        }, i)
                    }, e.EpsBankElement = Z, e.ExpressCheckoutElement = $, e.FpxBankElement = K, e.IbanElement = W, e.IdealBankElement = X, e.LinkAuthenticationElement = en, e.P24BankElement = Q, e.PaymentElement = J, e.PaymentMethodMessagingElement = ea, e.PaymentRequestButtonElement = et, e.ShippingAddressElement = ei, e.useCustomCheckout = function() {
                        R(t.useContext(A), "calls useCustomCheckout()");
                        var e = t.useContext(M);
                        if (!e) throw Error("Could not find CustomCheckout Context; You need to wrap the part of your app that calls useCustomCheckout() in an <CustomCheckoutProvider> provider.");
                        return e
                    }, e.useElements = function() {
                        return I("calls useElements()").elements
                    }, e.useStripe = function() {
                        return L("calls useStripe()").stripe
                    }
                }, "object" === a._(t) ? i(t, n(609)) : "function" == typeof define && define.amd ? define(["exports", "react"], i) : i((r = "u" > typeof globalThis ? globalThis : r || self).ReactStripe = {}, r.React)
            },
            890: function(e, t) {
                "use strict";

                function n(e) {
                    return (n = "function" == typeof Symbol && "symbol" == typeof Symbol.iterator ? function(e) {
                        return typeof e
                    } : function(e) {
                        return e && "function" == typeof Symbol && e.constructor === Symbol && e !== Symbol.prototype ? "symbol" : typeof e
                    })(e)
                }
                var r, i = "https://js.stripe.com/v3",
                    a = /^https:\/\/js\.stripe\.com\/v3\/?(\?.*)?$/,
                    o = "loadStripe.setLoadParameters was called but an existing Stripe.js script already exists in the document; existing script parameters will be used",
                    s = function() {
                        for (var e = document.querySelectorAll('script[src^="'.concat(i, '"]')), t = 0; t < e.length; t++) {
                            var n = e[t];
                            if (a.test(n.src)) return n
                        }
                        return null
                    },
                    u = function(e) {
                        var t = e && !e.advancedFraudSignals ? "?advancedFraudSignals=false" : "",
                            n = document.createElement("script");
                        n.src = "".concat(i).concat(t);
                        var r = document.head || document.body;
                        if (!r) throw Error("Expected document.body not to be null. Stripe.js requires a <body> element.");
                        return r.appendChild(n), n
                    },
                    c = function(e, t) {
                        e && e._registerWrapper && e._registerWrapper({
                            name: "stripe-js",
                            version: "3.4.1",
                            startTime: t
                        })
                    },
                    l = null,
                    d = null,
                    p = null,
                    f = function(e, t, n) {
                        if (null === e) return null;
                        var r = e.apply(void 0, t);
                        return c(r, n), r
                    },
                    h = function(e) {
                        var t = "invalid load parameters; expected object of shape\n\n    {advancedFraudSignals: boolean}\n\nbut received\n\n    ".concat(JSON.stringify(e), "\n");
                        if (null === e || "object" !== n(e)) throw Error(t);
                        if (1 === Object.keys(e).length && "boolean" == typeof e.advancedFraudSignals) return e;
                        throw Error(t)
                    },
                    m = !1,
                    v = function() {
                        for (var e, t = arguments.length, n = Array(t), i = 0; i < t; i++) n[i] = arguments[i];
                        m = !0;
                        var a = Date.now();
                        return (e = r, null !== l ? l : (l = new Promise(function(t, n) {
                            if ("u" < typeof window || "u" < typeof document) return void t(null);
                            if (window.Stripe && e && console.warn(o), window.Stripe) return void t(window.Stripe);
                            try {
                                var r, i = s();
                                i && e ? console.warn(o) : i ? i && null !== p && null !== d && (i.removeEventListener("load", p), i.removeEventListener("error", d), null == (r = i.parentNode) || r.removeChild(i), i = u(e)) : i = u(e), p = function() {
                                    window.Stripe ? t(window.Stripe) : n(Error("Stripe.js not available"))
                                }, d = function() {
                                    n(Error("Failed to load Stripe.js"))
                                }, i.addEventListener("load", p), i.addEventListener("error", d)
                            } catch (e) {
                                n(e);
                                return
                            }
                        })).catch(function(e) {
                            return l = null, Promise.reject(e)
                        })).then(function(e) {
                            return f(e, n, a)
                        })
                    };
                v.setLoadParameters = function(e) {
                    if (!(m && r && Object.keys(h(e)).reduce(function(t, n) {
                            var i;
                            return t && e[n] === (null == (i = r) ? void 0 : i[n])
                        }, !0))) {
                        if (m) throw Error("You cannot change load parameters after calling loadStripe");
                        r = h(e)
                    }
                }, t.loadStripe = v
            },
            696: function(e, t, n) {
                e.exports = n(890)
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
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, i, a = {
                        exports: {}
                    },
                    o = a.exports = {};

                function s() {
                    throw Error("setTimeout has not been defined")
                }

                function u() {
                    throw Error("clearTimeout has not been defined")
                }
                try {
                    n = "function" == typeof setTimeout ? setTimeout : s
                } catch (e) {
                    n = s
                }
                try {
                    r = "function" == typeof clearTimeout ? clearTimeout : u
                } catch (e) {
                    r = u
                }

                function c(e) {
                    if (n === setTimeout) return setTimeout(e, 0);
                    if ((n === s || !n) && setTimeout) return n = setTimeout, setTimeout(e, 0);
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
                    d = !1,
                    p = -1;

                function f() {
                    d && i && (d = !1, i.length ? l = i.concat(l) : p = -1, l.length && h())
                }

                function h() {
                    if (!d) {
                        var e = c(f);
                        d = !0;
                        for (var t = l.length; t;) {
                            for (i = l, l = []; ++p < t;) i && i[p].run();
                            p = -1, t = l.length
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

                function b() {}
                o.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    l.push(new m(e, t)), 1 !== l.length || d || c(h)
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
                    y = a.exports.binding,
                    w = {},
                    E = "browser",
                    P = "browser",
                    S = "browser",
                    x = [],
                    T = {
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
                        emitWarning: b,
                        prependListener: a.exports.prependListener,
                        prependOnceListener: a.exports.prependOnceListener,
                        listeners: a.exports.listeners,
                        binding: y,
                        cwd: a.exports.cwd,
                        chdir: a.exports.chdir,
                        umask: a.exports.umask,
                        exit: b,
                        pid: 1,
                        features: w,
                        kill: b,
                        dlopen: b,
                        uptime: b,
                        memoryUsage: b,
                        uvCounters: b,
                        platform: E,
                        arch: P,
                        execPath: S,
                        execArgv: x
                    };
                t.addListener = a.exports.addListener, t.arch = P, t.argv = a.exports.argv, t.binding = y, t.browser = g, t.chdir = a.exports.chdir, t.cwd = a.exports.cwd, t.default = T, t.dlopen = b, t.emit = a.exports.emit, t.emitWarning = b, t.env = a.exports.env, t.execArgv = x, t.execPath = S, t.exit = b, t.features = w, t.kill = b, t.listeners = a.exports.listeners, t.memoryUsage = b, t.nextTick = a.exports.nextTick, t.off = a.exports.off, t.on = a.exports.on, t.once = a.exports.once, t.pid = 1, t.platform = E, t.prependListener = a.exports.prependListener, t.prependOnceListener = a.exports.prependOnceListener, t.removeAllListeners = a.exports.removeAllListeners, t.removeListener = a.exports.removeListener, t.title = a.exports.title, t.umask = a.exports.umask, t.uptime = b, t.uvCounters = b, t.version = a.exports.version, t.versions = a.exports.versions, e.exports = T
            },
            609: function(e) {
                "use strict";
                e.exports = window.React
            }
        },
        t = {};

    function n(r) {
        var i = t[r];
        if (void 0 !== i) return i.exports;
        var a = t[r] = {
            exports: {}
        };
        return e[r].call(a.exports, a, a.exports, n), a.exports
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
        }, n.o = function(e, t) {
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
            var e, t, r, i, a, o, s, u, c, l, d, p, f, h, m, v, b, g, y, w, E, P, S, x, T, C, N, I, k, D, A, R, M, _, O, L, j, U = window.ReactJSX,
                B = n(609),
                H = n.n(B),
                F = window.ReactDOM,
                V = n.n(F),
                G = window.Roblox,
                q = n.n(G);

            function z(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function Y(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        z(e, t, n[t])
                    })
                }
                return e
            }

            function K(e) {
                if (Array.isArray(e)) return e
            }

            function W() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function X(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function Q(e, t) {
                if (e) {
                    if ("string" == typeof e) return X(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return X(e, t)
                }
            }

            function Z(e, t) {
                return K(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var a = [],
                            o = !0,
                            s = !1;
                        try {
                            for (i = i.call(e); !(o = (n = i.next()).done) && (a.push(n.value), !t || a.length !== t); o = !0);
                        } catch (e) {
                            s = !0, r = e
                        } finally {
                            try {
                                o || null == i.return || i.return()
                            } finally {
                                if (s) throw r
                            }
                        }
                        return a
                    }
                }(e, t) || Q(e, t) || W()
            }

            function J(e, t) {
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

            function $(e) {
                return ($ = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function ee() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (ee = function() {
                    return !!e
                })()
            }
            var et = n(844);

            function en(e, t, n) {
                t = $(t);
                var r = ee() ? Reflect.construct(t, n || [], $(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, et._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function er(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function ei(e, t) {
                if (!er(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function ea(e, t) {
                return (ea = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function eo(e, t, n) {
                return (eo = ee() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && ea(i, n.prototype), i
                }).apply(null, arguments)
            }

            function es(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && ea(e, t)
            }

            function eu(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function ec(e) {
                return function(e) {
                    if (Array.isArray(e)) return X(e)
                }(e) || eu(e) || Q(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function el(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (el = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return eo(e, arguments, $(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), ea(n, e)
                })(e)
            }

            function ed(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function ep(e, t, n) {
                return t && ed(e.prototype, t), n && ed(e, n), e
            }

            function ef(e, t) {
                var n = t && t.cache ? t.cache : eg,
                    r = t && t.serializer ? t.serializer : ev;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? eh : em;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function eh(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.call(this, r), t.set(i, a)), a
            }

            function em(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.apply(this, r), t.set(i, a)), a
            }
            var ev = function() {
                    return JSON.stringify(arguments)
                },
                eb = function() {
                    function e() {
                        ei(this, e), this.cache = Object.create(null)
                    }
                    return ep(e, [{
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
                eg = {
                    create: function() {
                        return new eb
                    }
                },
                ey = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, em.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, eh.bind(this, e, n, r)
                    }
                },
                ew = function(e) {
                    function t(e, n) {
                        ei(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = en(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return es(t, e), t
                }(el(Error)),
                eE = ((t7 = eE || {}).MISSING_MESSAGE = "MISSING_MESSAGE", t7.MISSING_FORMAT = "MISSING_FORMAT", t7.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", t7.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", t7.INVALID_MESSAGE = "INVALID_MESSAGE", t7.INVALID_KEY = "INVALID_KEY", t7.FORMATTING_ERROR = "FORMATTING_ERROR", t7);

            function eP() {
                return {
                    dateTime: {},
                    number: {},
                    message: {},
                    relativeTime: {},
                    pluralRules: {},
                    list: {},
                    displayNames: {}
                }
            }

            function eS(e, t) {
                return ef(e, {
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
                    strategy: ey.variadic
                })
            }

            function ex(e, t) {
                return eS(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return eo(e, ec(n))
                }, t)
            }

            function eT(e) {
                return {
                    getDateTimeFormat: ex(Intl.DateTimeFormat, e.dateTime),
                    getNumberFormat: ex(Intl.NumberFormat, e.number),
                    getPluralRules: ex(Intl.PluralRules, e.pluralRules),
                    getRelativeTimeFormat: ex(Intl.RelativeTimeFormat, e.relativeTime),
                    getListFormat: ex(Intl.ListFormat, e.list),
                    getDisplayNames: ex(Intl.DisplayNames, e.displayNames)
                }
            }

            function eC(e, t) {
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

            function eN() {
                return (eN = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function eI(e) {
                return K(e) || eu(e) || Q(e) || W()
            }
            var ek = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                eD = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                eA = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                eR = /^(@+)?(\+|#+)?[rs]?$/g,
                eM = /(\*)(0+)|(#+)(0+)|(0+)/g,
                e_ = /^(0+)$/;

            function eO(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(eR, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function eL(e) {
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

            function ej(e) {
                var t = eL(e);
                return t || {}
            }
            var eU = ((t8 = {})[t8.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", t8[t8.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", t8[t8.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", t8[t8.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", t8[t8.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", t8[t8.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", t8[t8.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", t8[t8.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", t8[t8.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", t8[t8.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", t8[t8.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", t8[t8.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", t8[t8.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", t8[t8.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", t8[t8.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", t8[t8.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", t8[t8.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", t8[t8.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", t8[t8.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", t8[t8.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", t8[t8.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", t8[t8.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", t8[t8.INVALID_TAG = 23] = "INVALID_TAG", t8[t8.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", t8[t8.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", t8[t8.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", t8);

            function eB(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, et._)(e)) === "object" && 0 === e.type)
            }

            function eH(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, et._)(e)) === "object" && 1 === e.type)
            }
            var eF = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eV = {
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
                eG = new RegExp("^".concat(eF.source, "*")),
                eq = new RegExp("".concat(eF.source, "*$"));

            function ez(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var eY = !!Object.fromEntries,
                eK = !!String.prototype.trimStart,
                eW = !!String.prototype.trimEnd,
                eX = eY ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                            var s = Z(a.value, 2),
                                u = s[0],
                                c = s[1];
                            t[u] = c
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
                eQ = eK ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(eG, "")
                },
                eZ = eW ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(eq, "")
                },
                eJ = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                e$ = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        ei(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return ep(e, [{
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
                                                location: ez(n, this.clonePosition())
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
                                        location: ez(o, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && e0(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var u = this.parseLiteral(e, t);
                                        if (u.err) return u;
                                        r.push(u.val)
                                    }
                                else if (!n) return this.error(26, ez(this.clonePosition(), this.clonePosition()));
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
                                    location: ez(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, ez(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var a = i.val,
                                o = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, ez(n, this.clonePosition()));
                            if (this.isEOF() || !e0(this.char())) return this.error(23, ez(o, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, ez(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: a,
                                    location: ez(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, ez(o, this.clonePosition()))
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
                                    location: ez(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (e0(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, ec(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, ez(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, ez(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, ez(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, ez(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: ez(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, ez(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, ez(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, eJ.lastIndex = r, null != (t = eJ.exec(e)[1]) ? t : ""),
                                a = r + i.length;
                            return this.bumpTo(a), {
                                value: i,
                                location: ez(n, this.clonePosition())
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
                                    return this.error(4, ez(i, o));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var s, u = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var c = this.clonePosition(),
                                            l = this.parseSimpleArgStyleIfPossible();
                                        if (l.err) return l;
                                        var d = eZ(l.val);
                                        if (0 === d.length) return this.error(6, ez(this.clonePosition(), this.clonePosition()));
                                        u = {
                                            style: d,
                                            styleLocation: ez(c, this.clonePosition())
                                        }
                                    }
                                    var p = this.tryParseArgumentClose(r);
                                    if (p.err) return p;
                                    var f = ez(r, this.clonePosition());
                                    if (u && u.style.startsWith("::")) {
                                        var h = eQ(u.style.slice(2));
                                        if ("number" === a) {
                                            var m = this.parseNumberSkeletonFromString(h, u.styleLocation);
                                            if (m.err) return m;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: f,
                                                    style: m.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === h.length) return this.error(10, f);
                                        var v, b = h;
                                        return this.locale && (b = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var a = 0; r + 1 < e.length && e.charAt(r + 1) === i;) a++, r++;
                                                    var o = 1 + (1 & a),
                                                        s = a < 2 ? 1 : 3 + (a >> 1),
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
                                                            return "root" !== r && (t = e.maximize().region), (eV[t || ""] || eV[r || ""] || eV["".concat(r, "-001")] || eV["001"])[0]
                                                        }(t);
                                                    for (("H" == u || "k" == u) && (s = 0); s-- > 0;) n += "a";
                                                    for (; o-- > 0;) n = u + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(h, this.locale)), {
                                            val: {
                                                type: "date" === a ? 3 : 4,
                                                value: n,
                                                location: f,
                                                style: {
                                                    type: 1,
                                                    pattern: b,
                                                    location: u.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, b.replace(ek, function(e) {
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
                                            location: f,
                                            style: null != (s = null == u ? void 0 : u.style) ? s : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var g = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, ez(g, Y({}, g)));
                                    this.bumpSpace();
                                    var y = this.parseIdentifierIfPossible(),
                                        w = 0;
                                    if ("select" !== a && "offset" === y.value) {
                                        if (!this.bumpIf(":")) return this.error(13, ez(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var E = this.tryParseDecimalInteger(13, 14);
                                        if (E.err) return E;
                                        this.bumpSpace(), y = this.parseIdentifierIfPossible(), w = E.val
                                    }
                                    var P = this.tryParsePluralOrSelectOptions(e, a, t, y);
                                    if (P.err) return P;
                                    var S = this.tryParseArgumentClose(r);
                                    if (S.err) return S;
                                    var x = ez(r, this.clonePosition());
                                    if ("select" === a) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: eX(P.val),
                                            location: x
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: eX(P.val),
                                            offset: w,
                                            pluralType: "plural" === a ? "cardinal" : "ordinal",
                                            location: x
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, ez(i, o))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, ez(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, ez(n, this.clonePosition()));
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
                                    var t = e.split(eD).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        a = void 0;
                                    try {
                                        for (var o, s = t[Symbol.iterator](); !(r = (o = s.next()).done); r = !0) {
                                            var u = o.value.split("/");
                                            if (0 === u.length) throw Error("Invalid number skeleton");
                                            var c = eI(u),
                                                l = c[0],
                                                d = c.slice(1),
                                                p = !0,
                                                f = !1,
                                                h = void 0;
                                            try {
                                                for (var m, v = d[Symbol.iterator](); !(p = (m = v.next()).done); p = !0) {
                                                    var b = m.value;
                                                    if (0 === b.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                f = !0, h = e
                                            } finally {
                                                try {
                                                    p || null == v.return || v.return()
                                                } finally {
                                                    if (f) throw h
                                                }
                                            }
                                            n.push({
                                                stem: l,
                                                options: d
                                            })
                                        }
                                    } catch (e) {
                                        i = !0, a = e
                                    } finally {
                                        try {
                                            r || null == s.return || s.return()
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
                                                var s = a.value;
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
                                                        t = Y(J(Y({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return Y({}, e, ej(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = Y(J(Y({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return Y({}, e, ej(t))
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
                                                        s.options[0].replace(eM, function(e, n, r, i, a, o) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && a) throw Error("We currently do not support maximum integer digits");
                                                            else if (o) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (e_.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (eA.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(eA, function(e, n, r, i, a, o) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : a && o ? (t.minimumFractionDigits = a.length, t.maximumFractionDigits = a.length + o.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var u = s.options[0];
                                                    "w" === u ? t = J(Y({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : u && (t = Y({}, t, eO(u)));
                                                    continue
                                                }
                                                if (eR.test(s.stem)) {
                                                    t = Y({}, t, eO(s.stem));
                                                    continue
                                                }
                                                var c = eL(s.stem);
                                                c && (t = Y({}, t, c));
                                                var l = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !e_.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                l && (t = Y({}, t, l))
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
                            for (var i = !1, a = [], o = new Set, s = r.value, u = r.location;;) {
                                if (0 === s.length) {
                                    var c, l = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var d = this.tryParseDecimalInteger(16, 19);
                                        if (d.err) return d;
                                        u = ez(l, this.clonePosition()), s = this.message.slice(l.offset, this.offset())
                                    } else break
                                }
                                if (o.has(s)) return this.error("select" === t ? 21 : 20, u);
                                "other" === s && (i = !0), this.bumpSpace();
                                var p = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, ez(this.clonePosition(), this.clonePosition()));
                                var f = this.parseMessage(e + 1, t, n);
                                if (f.err) return f;
                                var h = this.tryParseArgumentClose(p);
                                if (h.err) return h;
                                a.push([s, {
                                    value: f.val,
                                    location: ez(p, this.clonePosition())
                                }]), o.add(s), this.bumpSpace(), s = (c = this.parseIdentifierIfPossible()).value, u = c.location
                            }
                            return 0 === a.length ? this.error("select" === t ? 15 : 16, ez(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, ez(this.clonePosition(), this.clonePosition())) : {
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
                            var s = ez(r, this.clonePosition());
                            return i ? Number.isSafeInteger(a *= n) ? {
                                val: a,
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

            function e0(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var e1 = function(e) {
                    function t(e, n, r) {
                        var i;
                        return ei(this, t), (i = en(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return es(t, e), ep(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(el(Error)),
                e2 = function(e) {
                    function t(e, n, r, i) {
                        return ei(this, t), en(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return es(t, e), t
                }(e1),
                e4 = function(e) {
                    function t(e, n, r) {
                        return ei(this, t), en(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return es(t, e), t
                }(e1),
                e3 = function(e) {
                    function t(e, n) {
                        return ei(this, t), en(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return es(t, e), t
                }(e1);

            function e5(e) {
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
            var e6 = ((t9 = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        a = arguments.length > 2 ? arguments[2] : void 0,
                        o = arguments.length > 3 ? arguments[3] : void 0;
                    if (ei(this, e), this.formatterCache = {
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
                            return function e(t, n, r, i, a, o, s) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var u = [],
                                    c = !0,
                                    l = !1,
                                    d = void 0;
                                try {
                                    for (var p, f = t[Symbol.iterator](); !(c = (p = f.next()).done); c = !0) {
                                        var h = p.value;
                                        if (0 === h.type) {
                                            u.push({
                                                type: 0,
                                                value: h.value
                                            });
                                            continue
                                        }
                                        if (7 === h.type) {
                                            "number" == typeof o && u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(o)
                                            });
                                            continue
                                        }
                                        var m = h.value;
                                        if (!(a && m in a)) throw new e3(m, s);
                                        var v = a[m];
                                        if (1 === h.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : (0, et._)(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : (0, et._)(v)) === "bigint" ? String(v) : ""), u.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === h.type) {
                                            var b = "string" == typeof h.style ? i.date[h.style] : eH(h.style) ? h.style.parsedOptions : void 0;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, b).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === h.type) {
                                            var g = "string" == typeof h.style ? i.time[h.style] : eH(h.style) ? h.style.parsedOptions : i.time.medium;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === h.type) {
                                            var y = "string" == typeof h.style ? i.number[h.style] : eB(h.style) ? h.style.parsedOptions : void 0;
                                            if (y && y.scale) {
                                                var w = y.scale || 1;
                                                if ((void 0 === v ? "undefined" : (0, et._)(v)) === "bigint") {
                                                    if (!Number.isInteger(w)) throw TypeError("Cannot apply fractional scale ".concat(w, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    v *= BigInt(w)
                                                } else v *= w
                                            }
                                            u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (8 === h.type) {
                                            var E = h.children,
                                                P = h.value,
                                                S = a[P];
                                            if ("function" != typeof S) throw new e4(P, "function", s);
                                            var x = S(e(E, n, r, i, a, o).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(x) || (x = [x]), u.push.apply(u, ec(x.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === h.type) {
                                            var T = v,
                                                C = (Object.prototype.hasOwnProperty.call(h.options, T) ? h.options[T] : void 0) || h.options.other;
                                            if (!C) throw new e2(h.value, v, Object.keys(h.options), s);
                                            u.push.apply(u, ec(e(C.value, n, r, i, a)));
                                            continue
                                        }
                                        if (6 === h.type) {
                                            var N = "=".concat(v),
                                                I = Object.prototype.hasOwnProperty.call(h.options, N) ? h.options[N] : void 0;
                                            if (!I) {
                                                if (!Intl.PluralRules) throw new e1('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", s);
                                                var k = (void 0 === v ? "undefined" : (0, et._)(v)) === "bigint" ? Number(v) : v,
                                                    D = r.getPluralRules(n, {
                                                        type: h.pluralType
                                                    }).select(k - (h.offset || 0));
                                                I = (Object.prototype.hasOwnProperty.call(h.options, D) ? h.options[D] : void 0) || h.options.other
                                            }
                                            if (!I) throw new e2(h.value, v, Object.keys(h.options), s);
                                            var A = (void 0 === v ? "undefined" : (0, et._)(v)) === "bigint" ? Number(v) : v;
                                            u.push.apply(u, ec(e(I.value, n, r, i, a, A - (h.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    l = !0, d = e
                                } finally {
                                    try {
                                        c || null == f.return || f.return()
                                    } finally {
                                        if (l) throw d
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
                        var s = o || {},
                            u = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(s), eN({}, s));
                        this.ast = e.__parse(t, J(Y({}, u), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, a ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = a[t]) ? Y({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = Y({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, Y({}, n)) : n), this.formatters = o && o.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: ef(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return eo(Intl.NumberFormat, ec(t))
                            }, {
                                cache: e5(e.number),
                                strategy: ey.variadic
                            }),
                            getDateTimeFormat: ef(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return eo(Intl.DateTimeFormat, ec(t))
                            }, {
                                cache: e5(e.dateTime),
                                strategy: ey.variadic
                            }),
                            getPluralRules: ef(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return eo(Intl.PluralRules, ec(t))
                            }, {
                                cache: e5(e.pluralRules),
                                strategy: ey.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return ep(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, t9.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, t9.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new e$(e, t = Y({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(eU[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && eB(t.style) || (3 === t.type || 4 === t.type) && eH(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, t9.formats = {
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
            }, t9);

            function e7() {
                for (var e, t, n, r, i, a = arguments.length, o = Array(a), s = 0; s < a; s++) o[s] = arguments[s];
                var u = Z(o, 4),
                    c = (u[0], u[1]),
                    l = u[2],
                    d = u[3];
                if (Array.isArray(c)) throw new ew(eE.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === c ? "undefined" : (0, et._)(c))) throw new ew(eE.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof c) {
                    var p = l || /'[{}<#|']/.test(c) ? void 0 : c;
                    if (p) return p
                }
                var f = d.cache,
                    h = d.formats,
                    m = d.formatters,
                    v = d.globalFormats,
                    b = d.locale,
                    g = d.timeZone;
                m.getMessageFormat || (m.getMessageFormat = eS(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new e6(t[0], t[1], t[2], Y({
                        formatters: m
                    }, t[3]))
                }, f.message));
                try {
                    i = m.getMessageFormat(c, b, (e = e6.formats.date, t = e6.formats.time, n = Y({}, null == v ? void 0 : v.dateTime, null == h ? void 0 : h.dateTime), r = {
                        date: Y({}, e, n),
                        time: Y({}, t, n),
                        number: Y({}, null == v ? void 0 : v.number, null == h ? void 0 : h.number)
                    }, g && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            a = void 0;
                        try {
                            for (var o, s = Object.entries(t)[Symbol.iterator](); !(n = (o = s.next()).done); n = !0) {
                                var u = Z(o.value, 2),
                                    c = u[0],
                                    l = u[1];
                                t[c] = Y({
                                    timeZone: g
                                }, l)
                            }
                        } catch (e) {
                            i = !0, a = e
                        } finally {
                            try {
                                n || null == s.return || s.return()
                            } finally {
                                if (i) throw a
                            }
                        }
                    }), r), {
                        formatters: J(Y({}, m), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return m.getDateTimeFormat(e, J(Y({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : g
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new ew(eE.INVALID_MESSAGE, void 0)
                }
                var y = i.format(l);
                return (0, B.isValidElement)(y) || Array.isArray(y) || "string" == typeof y ? y : String(y)
            }

            function e8() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function e9(e) {
                return e8(e.namespace, e.key)
            }

            function te(e) {
                console.error(e)
            }

            function tt(e, t, n, r) {
                var i = e8(r, n);
                if (!t) throw Error(i);
                var a = t;
                return n.split(".").forEach(function(t) {
                    var n = a[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    a = n
                }), a
            }
            e7.raw = !0;
            var tn = {
                    second: 1,
                    seconds: 1,
                    minute: 60,
                    minutes: 60,
                    hour: 3600,
                    hours: 3600,
                    day: 86400,
                    days: 86400,
                    week: 604800,
                    weeks: 604800,
                    month: 2628e3,
                    months: 2628e3,
                    quarter: 7884e3,
                    quarters: 7884e3,
                    year: 31536e3,
                    years: 31536e3
                },
                tr = (0, B.createContext)(void 0);

            function ti(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    a = e.messages,
                    o = e.now,
                    s = e.onError,
                    u = e.timeZone,
                    c = (0, B.useContext)(tr),
                    l = (0, B.useMemo)(function() {
                        return (null == c ? void 0 : c.cache) || eP()
                    }, [i, null == c ? void 0 : c.cache]),
                    d = (0, B.useMemo)(function() {
                        return (null == c ? void 0 : c.formatters) || eT(l)
                    }, [l, null == c ? void 0 : c.formatters]),
                    p = (0, B.useMemo)(function() {
                        var e, t, p, f, h;
                        return J(Y({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == c ? void 0 : c.formats : n,
                            getMessageFallback: r || (null == c ? void 0 : c.getMessageFallback),
                            messages: void 0 === a ? null == c ? void 0 : c.messages : a,
                            now: o || (null == c ? void 0 : c.now),
                            onError: s || (null == c ? void 0 : c.onError),
                            timeZone: u || (null == c ? void 0 : c.timeZone)
                        }).formats, p = e.getMessageFallback, f = e.messages, h = e.onError, J(Y({}, eC(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: f || void 0,
                            onError: h || te,
                            getMessageFallback: p || e9
                        }))), {
                            formatters: d,
                            cache: l
                        })
                    }, [l, n, d, r, i, a, o, s, c, u]);
                return (0, U.jsx)(tr.Provider, {
                    value: p,
                    children: t
                })
            }

            function ta() {
                var e = (0, B.useContext)(tr);
                if (!e) throw Error(void 0);
                return e
            }
            var to = !1,
                ts = "u" < typeof window;

            function tu() {
                var e = ta(),
                    t = e.formats,
                    n = e.formatters,
                    r = e.locale,
                    i = e.now,
                    a = e.onError,
                    o = e.timeZone;
                return (0, B.useMemo)(function() {
                    return function(e) {
                        var t = e._cache,
                            n = void 0 === t ? eP() : t,
                            r = e._formatters,
                            i = void 0 === r ? eT(n) : r,
                            a = e.formats,
                            o = e.locale,
                            s = e.onError,
                            u = void 0 === s ? te : s,
                            c = e.timeZone;

                        function l(e) {
                            return (null == e ? void 0 : e.timeZone) || (c ? e = J(Y({}, e), {
                                timeZone: c
                            }) : u(new ew(eE.ENVIRONMENT_FALLBACK, void 0))), e
                        }

                        function d(e, t, n, r, i) {
                            var a;
                            try {
                                a = function(e, t, n) {
                                    var r;
                                    if ("string" == typeof t) {
                                        if (!(r = null == e ? void 0 : e[t])) {
                                            var i = new ew(eE.MISSING_FORMAT, void 0);
                                            throw u(i), i
                                        }
                                    } else r = t;
                                    return n && (r = Y({}, r, n)), r
                                }(n, e, t)
                            } catch (e) {
                                return i()
                            }
                            try {
                                return r(a)
                            } catch (e) {
                                return u(new ew(eE.FORMATTING_ERROR, e.message)), i()
                            }
                        }

                        function p(e, t, n) {
                            return d(t, n, null == a ? void 0 : a.dateTime, function(t) {
                                return t = l(t), i.getDateTimeFormat(o, t).format(e)
                            }, function() {
                                return String(e)
                            })
                        }

                        function f() {
                            return e.now ? e.now : (u(new ew(eE.ENVIRONMENT_FALLBACK, void 0)), new Date)
                        }
                        return {
                            dateTime: p,
                            number: function(e, t, n) {
                                return d(t, n, null == a ? void 0 : a.number, function(t) {
                                    return i.getNumberFormat(o, t).format(e)
                                }, function() {
                                    return String(e)
                                })
                            },
                            relativeTime: function(e, t) {
                                try {
                                    var n, r, a, s, c = {};
                                    er(t, Date) || "number" == typeof t ? a = new Date(t) : t && (a = null != t.now ? new Date(t.now) : f(), s = t.unit, c.style = t.style, c.numberingSystem = t.numberingSystem), a || (a = f());
                                    var l = (new Date(e).getTime() - a.getTime()) / 1e3;
                                    s || (s = (n = Math.abs(l)) < 60 ? "second" : n < 3600 ? "minute" : n < 86400 ? "hour" : n < 604800 ? "day" : n < 2628e3 ? "week" : n < 31536e3 ? "month" : "year"), c.numeric = "second" === s ? "auto" : "always";
                                    var d = (r = s, Math.round(l / tn[r]));
                                    return i.getRelativeTimeFormat(o, c).format(d, s)
                                } catch (t) {
                                    return u(new ew(eE.FORMATTING_ERROR, t.message)), String(e)
                                }
                            },
                            list: function(e, t, n) {
                                var r = [],
                                    s = new Map,
                                    u = 0,
                                    c = !0,
                                    l = !1,
                                    p = void 0;
                                try {
                                    for (var f, h = e[Symbol.iterator](); !(c = (f = h.next()).done); c = !0) {
                                        var m = f.value,
                                            v = void 0;
                                        "object" == (void 0 === m ? "undefined" : (0, et._)(m)) ? (v = String(u), s.set(v, m)) : v = String(m), r.push(v), u++
                                    }
                                } catch (e) {
                                    l = !0, p = e
                                } finally {
                                    try {
                                        c || null == h.return || h.return()
                                    } finally {
                                        if (l) throw p
                                    }
                                }
                                return d(t, n, null == a ? void 0 : a.list, function(e) {
                                    var t = i.getListFormat(o, e).formatToParts(r).map(function(e) {
                                        return "literal" === e.type ? e.value : s.get(e.value) || e.value
                                    });
                                    return s.size > 0 ? t : t.join("")
                                }, function() {
                                    return String(e)
                                })
                            },
                            dateTimeRange: function(e, t, n, r) {
                                return d(n, r, null == a ? void 0 : a.dateTime, function(n) {
                                    return n = l(n), i.getDateTimeFormat(o, n).formatRange(e, t)
                                }, function() {
                                    return [p(e), p(t)].join(" – ")
                                })
                            },
                            displayName: function(e, t, n) {
                                return d(t, n, null == a ? void 0 : a.displayName, function(t) {
                                    return i.getDisplayNames(o, t).of(e)
                                }, function() {
                                    return e
                                })
                            }
                        }
                    }({
                        formats: t,
                        locale: r,
                        now: i,
                        onError: a,
                        timeZone: o,
                        _formatters: n
                    })
                }, [t, n, i, r, a, o])
            }
            var tc = window.Roblox["core-lib"].index;
            ec(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(ec(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var tl = ec(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(ec(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                td = ec(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(ec(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"])),
                tp = function(e) {
                    var t = Z(e.split("-"), 2),
                        n = t[0],
                        r = t[1];
                    return "".concat(n, "-").concat(null == r ? void 0 : r.toUpperCase())
                };
            ec(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(ec(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var tf = new Map([
                ["zh_cjv", "zh_cn"]
            ]);

            function th() {
                var e, t;
                return null != (e = null != (t = function() {
                    if (!("u" < typeof document)) {
                        var e = document.documentElement.lang;
                        if (e) return (0, tc.arrayIncludes)(td, e) ? e.toLowerCase() : void 0
                    }
                }()) ? t : function() {
                    if ("u" < typeof document) return;
                    var e, t = document.querySelector('meta[name="locale-data"]');
                    if (er(t, HTMLMetaElement)) {
                        var n = t.dataset.languageCode;
                        if (n) {
                            var r = null != (e = tf.get(n)) ? e : n;
                            if ((0, tc.arrayIncludes)(tl, r)) return r.replace("_", "-")
                        }
                    }
                }()) ? e : "en-us"
            }
            var tm = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                tv = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                tb = function(e) {
                    return e >= "0" && e <= "9"
                },
                tg = /^[0-9a-f]{4}$/i,
                ty = ["number", "date", "time"],
                tw = ["plural", "selectordinal"],
                tE = function() {
                    function e(t) {
                        ei(this, e), z(this, "source", void 0), z(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return ep(e, [{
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
                                    r = tg.test(n) ? tm(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return tv(e) ? (this.position += 1, e) : null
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
                                for (; tb(this.peek());) this.position += 1;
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
                                r = ty.find(function(e) {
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
                            var a = tw.find(function(e) {
                                    return n.consume(e)
                                }),
                                o = null != a ? a : this.consume("select") ? "select" : null;
                            if (null == o || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== o && this.consume("offset:")) {
                                this.whitespace();
                                var s = this.number();
                                if (null == s) return null;
                                t = s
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
                            if (this.consume("{"), this.whitespace(), tb(this.peek())) t = this.number();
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
                tP = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var s, u = e[Symbol.iterator](); !(i = (s = u.next()).done); i = !0) {
                            var c = s.value;
                            "'" === c ? n += "''" : (("{}<".includes(c) || t && "#" === c) && (r || (n += "'", r = !0)), n += c)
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
                tS = function(e, t) {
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
                        if ("text" === e.type) return tP(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = Z(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(tS(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                tx = function(e) {
                    var t = new tE(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? tP(e, !1) : tS(t, !1)
                },
                tT = function(e) {
                    return e.replaceAll(".", ":")
                },
                tC = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                tN = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = Z(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [tT(n), tx(r)]
                        ]
                    }))
                },
                tI = function(e) {
                    var t = tC(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [tT(e), Y({}, tN(null == i ? void 0 : i[e]), tN(null == n ? void 0 : n[e]), tN(null == r ? void 0 : r[e]))]
                    }))
                },
                tk = function(e) {
                    var t = e.namespaces,
                        n = e.locale,
                        r = e.children,
                        i = t.join(","),
                        a = (0, B.useMemo)(function() {
                            return tI(t)
                        }, [i]);
                    return (0, U.jsx)(ti, {
                        locale: null != n ? n : th(),
                        messages: a,
                        children: r
                    })
                },
                tD = window.ReactUtilities,
                tA = window.ReactRouterDOM,
                tR = window.TanstackQuery,
                tM = window.Roblox.ui,
                t_ = window.Roblox["core-scripts"].react,
                tO = {
                    common: ["CommonUI.Features", "CommonUI.Controls", "Feature.RobloxSubscription"],
                    feature: "Feature.AccountSettings"
                };

            function tL(e, t, n, r, i, a, o) {
                try {
                    var s = e[a](o),
                        u = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(u) : Promise.resolve(u).then(r, i)
            }

            function tj(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var a = e.apply(t, n);

                        function o(e) {
                            tL(a, r, i, o, s, "next", e)
                        }

                        function s(e) {
                            tL(a, r, i, o, s, "throw", e)
                        }
                        o(void 0)
                    })
                }
            }

            function tU(e, t) {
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
                    s = Object.defineProperty;
                return s(o, "next", {
                    value: u(0)
                }), s(o, "throw", {
                    value: u(1)
                }), s(o, "return", {
                    value: u(2)
                }), "function" == typeof Symbol && s(o, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), o;

                function u(s) {
                    return function(u) {
                        var c = [s, u];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, c[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & c[0] ? r.return : c[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, c[1])).done) return i;
                            switch (r = 0, i && (c = [2 & c[0], i.value]), c[0]) {
                                case 0:
                                case 1:
                                    i = c;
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
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!i || c[1] > i[0] && c[1] < i[3])) {
                                        a.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && a.label < i[1]) {
                                        a.label = i[1], i = c;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(c);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            c = t.call(e, a)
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
            var tB = window.EventTracker,
                tH = window.HeaderScripts,
                tF = window.CoreUtilities,
                tV = function(e, t) {
                    return (tV = Object.setPrototypeOf || er({
                        __proto__: []
                    }, Array) && function(e, t) {
                        e.__proto__ = t
                    } || function(e, t) {
                        for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
                    })(e, t)
                };

            function tG(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

                function n() {
                    this.constructor = e
                }
                tV(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
            }
            var tq = function() {
                return (tq = Object.assign || function(e) {
                    for (var t, n = 1, r = arguments.length; n < r; n++)
                        for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                    return e
                }).apply(this, arguments)
            };

            function tz(e, t, n, r) {
                return new(n || (n = Promise))(function(i, a) {
                    function o(e) {
                        try {
                            u(r.next(e))
                        } catch (e) {
                            a(e)
                        }
                    }

                    function s(e) {
                        try {
                            u(r.throw(e))
                        } catch (e) {
                            a(e)
                        }
                    }

                    function u(e) {
                        var t;
                        e.done ? i(e.value) : (er(t = e.value, n) ? t : new n(function(e) {
                            e(t)
                        })).then(o, s)
                    }
                    u((r = r.apply(e, t || [])).next())
                })
            }

            function tY(e, t) {
                var n, r, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
                return o.next = s(0), o.throw = s(1), o.return = s(2), "function" == typeof Symbol && (o[Symbol.iterator] = function() {
                    return this
                }), o;

                function s(s) {
                    return function(u) {
                        var c = [s, u];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, c[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & c[0] ? r.return : c[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, c[1])).done) return i;
                            switch (r = 0, i && (c = [2 & c[0], i.value]), c[0]) {
                                case 0:
                                case 1:
                                    i = c;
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
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!i || c[1] > i[0] && c[1] < i[3])) {
                                        a.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && a.label < i[1]) {
                                        a.label = i[1], i = c;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(c);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            c = t.call(e, a)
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

            function tK(e, t, n) {
                if (n || 2 == arguments.length)
                    for (var r, i = 0, a = t.length; i < a; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                return e.concat(r || Array.prototype.slice.call(t))
            }
            "function" == typeof SuppressedError && SuppressedError;
            var tW = {
                    envName: ""
                },
                tX = !1,
                tQ = function() {
                    try {
                        if ("u" < typeof window) return tq({}, tW);
                        var e = localStorage.getItem("Roblox.MrRouterConfig");
                        if (null == e) return tq({}, tW);
                        var t = JSON.parse(e);
                        if ("object" != (void 0 === t ? "undefined" : (0, et._)(t)) || null === t) return tq({}, tW);
                        var n = tq(tq({}, tW), "envName" in t && "string" == typeof t.envName && {
                            envName: t.envName
                        });
                        return n.envName && !tX && (tX = !0, console.warn('[MrRouter] Routing to non-production environment: "'.concat(n.envName, '"'))), n
                    } catch (e) {
                        return tq({}, tW)
                    }
                },
                tZ = "mrrouter-env",
                tJ = "tracestate",
                t$ = "traceparent",
                t0 = function(e) {
                    var t = e.indexOf("=");
                    return (-1 === t ? e : e.slice(0, t)).trim()
                },
                t1 = function(e, t) {
                    var n = "".concat(tZ, "=").concat(encodeURIComponent(t)),
                        r = null == e ? void 0 : e.trim(),
                        i = r ? r.split(",") : [],
                        a = i.findIndex(function(e) {
                            return t0(e) === tZ
                        });
                    if (-1 === a) return tK(tK([], i.map(function(e) {
                        return e.trim()
                    }), !0), [n], !1).join(",");
                    var o = i.filter(function(e) {
                        return t0(e) !== tZ
                    }).map(function(e) {
                        return e.trim()
                    });
                    return o.splice(a, 0, n), o.join(",")
                },
                t2 = function(e) {
                    var t = new Uint8Array(e);
                    return crypto.getRandomValues(t), Array.from(t, function(e) {
                        return e.toString(16).padStart(2, "0")
                    }).join("")
                },
                t4 = "u" > typeof crypto && "function" == typeof crypto.randomUUID,
                t3 = function() {
                    return t4 ? crypto.randomUUID().replaceAll("-", "").slice(0, 32) : t2(16)
                },
                t5 = function() {
                    return t4 ? crypto.randomUUID().replaceAll("-", "").slice(0, 16) : t2(8)
                },
                t6 = function(e) {
                    var t = tQ().envName;
                    if (t.length > 0 && (e[tJ] = t1(e[tJ], t), !e[t$])) {
                        var n = t3(),
                            r = t5();
                        e[t$] = "00-".concat(n, "-").concat(r, "-01")
                    }
                };
            n(773);
            var t7, t8, t9, ne, nt = function(e) {
                    return e.replace(/#.*$/, "").replace(/\?.*$/, "").replace(/\/\d+/, "/number")
                },
                nn = function(e, t) {
                    return !1 === t.ok && !1 === [401, 403, 404].includes(t.status) && e(Error("Network error"), {
                        tags: {
                            apiUrl: nt(t.url),
                            apiStatus: null == t ? void 0 : t.status,
                            cors: !1
                        }
                    }), t
                },
                nr = function(e, t) {
                    e(Error("Network error"), {
                        tags: {
                            apiUrl: nt(t),
                            cors: !0
                        }
                    })
                },
                ni = function() {
                    function e(e) {
                        this.captureException = e
                    }
                    return e.prototype.post = function(e) {
                        return tz(this, void 0, void 0, function() {
                            return tY(this, function(t) {
                                return [2, nn(this.captureException, e.response)]
                            })
                        })
                    }, e.prototype.onError = function(e) {
                        return tz(this, void 0, void 0, function() {
                            return tY(this, function(t) {
                                return nr(this.captureException, e.url), [2]
                            })
                        })
                    }, e
                }(),
                na = function(e) {
                    if (document) {
                        var t, n, r = document.getElementById("hba-frame");
                        return null === r && ((t = document.createElement("iframe")).id = "hba-frame", t.style.cssText = "position: fixed; top: 0; left: 0; width: 0%; height: 0%; z-index: -1", t.src = "https://www.".concat(e, "/hba/iframe"), n = t, r = (null == document ? void 0 : document.body) ? document.body.appendChild(n) : null), r
                    }
                    return null
                },
                no = function() {
                    var e = window.location.hostname.split(".").slice(0, -2).join(".");
                    return e.includes("create") ? "creator_hub" : e.includes("advertise") ? "ads_manager" : "creator_hub"
                },
                ns = function(e, t) {
                    try {
                        fetch("https://apis.".concat(e, "/account-security-service/v1/metrics/record"), {
                            method: "POST",
                            body: JSON.stringify({
                                name: "load_time_hba_frame",
                                value: t,
                                labelValues: {
                                    origin_site: no()
                                }
                            })
                        })
                    } catch (e) {}
                },
                nu = function(e, t) {
                    try {
                        fetch("https://apis.".concat(e, "/account-security-service/v1/metrics/record"), {
                            method: "POST",
                            body: JSON.stringify({
                                name: "response_time_hba_frame",
                                value: t,
                                labelValues: {
                                    origin_site: no()
                                }
                            })
                        })
                    } catch (e) {}
                },
                nc = function(e, t, n) {
                    return void 0 === n && (n = 1500), new Promise(function(r, i) {
                        var a, o, s = performance.now(),
                            u = window.setTimeout(function() {
                                ns(e, performance.now() - s),
                                    function(e) {
                                        try {
                                            fetch("https://apis.".concat(e, "/account-security-service/v1/metrics/record"), {
                                                method: "POST",
                                                body: JSON.stringify({
                                                    name: "event_hba_frame",
                                                    value: 1,
                                                    labelValues: {
                                                        event_type: "FrameLoadTimedOut",
                                                        origin_site: no()
                                                    }
                                                })
                                            })
                                        } catch (e) {}
                                    }(e), i(Error("Promise timed out after ".concat(n, " ms")))
                            }, n),
                            c = a = function(t) {
                                var n = t.data;
                                t.origin === "https://www.".concat(e) && "dataFromHbaFrame" === n.msg && "loaded" === n.data.type && (window.removeEventListener("message", a, !1), window.clearTimeout(u), ns(e, performance.now() - s), r())
                            };
                        window.addEventListener("message", c, !1), null == (o = t.contentWindow) || o.postMessage({
                            msg: "checkLoadedRequest"
                        }, "https://www.".concat(e))
                    })
                },
                nl = function(e, t, n, r, i, a, o) {
                    var s;
                    if (void 0 === o && (o = 100), window) {
                        var u, c = performance.now(),
                            l = window.setTimeout(function() {
                                nu(n, performance.now() - c),
                                    function(e) {
                                        try {
                                            fetch("https://apis.".concat(e, "/account-security-service/v1/metrics/record"), {
                                                method: "POST",
                                                body: JSON.stringify({
                                                    name: "event_hba_frame",
                                                    value: 1,
                                                    labelValues: {
                                                        event_type: "FrameResponseTimedOut",
                                                        origin_site: no()
                                                    }
                                                })
                                            })
                                        } catch (e) {}
                                    }(n), e({
                                        url: i.url,
                                        init: i.init
                                    })
                            }, o),
                            d = u = function(t) {
                                var r = t.data,
                                    o = i.url,
                                    s = i.init;
                                if (t.origin === "https://www.".concat(n) && "dataFromHbaFrame" === r.msg && "batHeader" === r.data.type && (!r.data.identifier || r.data.identifier === a))
                                    if (!r.data.isError && r.data.batHeader) {
                                        window.clearTimeout(l), window.removeEventListener("message", u, !1), nu(n, performance.now() - c);
                                        var d = r.data.batHeader;
                                        e({
                                            url: o,
                                            init: tq(tq({}, s), {
                                                headers: tq(tq({}, s.headers), {
                                                    "x-bound-auth-token": d["x-bound-auth-token"]
                                                })
                                            })
                                        })
                                    } else window.clearTimeout(l), window.removeEventListener("message", u, !1), nu(n, performance.now() - c), e({
                                        url: o,
                                        init: s
                                    })
                            };
                        window.addEventListener("message", d, !1), null == (s = r.contentWindow) || s.postMessage({
                            msg: "signSubdomainRequest",
                            identifier: a,
                            serializedSubdomainRequestData: JSON.stringify({
                                url: i.url,
                                requestInit: i.init
                            })
                        }, "https://www.".concat(n))
                    }
                },
                nd = function() {
                    return crypto.randomUUID()
                },
                np = function() {
                    function e(e, t, n) {
                        void 0 === t && (t = 1500), void 0 === n && (n = 100), this.robloxSiteDomain = e, this.hbaFrameAlreadyLoaded = !1, this.hbaFrameLoadFailed = !1, this.hbaFrame = null, this.loadTimeOut = t, this.dataTimeOut = n
                    }
                    return e.prototype.getOrCreateHbaFrame = function() {
                        return na(this.robloxSiteDomain)
                    }, e.prototype.pre = function(e) {
                        var t = this;
                        return new Promise(function(n, r) {
                            var i = e.url,
                                a = e.init;
                            if (t.hbaFrame = t.getOrCreateHbaFrame(), null !== t.hbaFrame) {
                                var o = nd();
                                t.hbaFrameAlreadyLoaded ? nl(n, 0, t.robloxSiteDomain, t.hbaFrame, e, o, t.dataTimeOut) : t.hbaFrameLoadFailed ? n({
                                    url: i,
                                    init: a
                                }) : nc(t.robloxSiteDomain, t.hbaFrame, t.loadTimeOut).then(function() {
                                    t.hbaFrame ? (t.hbaFrameAlreadyLoaded = !0, nl(n, 0, t.robloxSiteDomain, t.hbaFrame, e, o, t.dataTimeOut)) : n({
                                        url: i,
                                        init: a
                                    })
                                }).catch(function() {
                                    t.hbaFrameLoadFailed = !0, n({
                                        url: i,
                                        init: a
                                    })
                                })
                            } else n({
                                url: i,
                                init: a
                            })
                        })
                    }, e
                }();
            (t = ne || (ne = {})).UNKNOWN = "unknown", t.INVALIDATED = "invalidated", t.ABANDONED = "abandoned", t.LOADFAILED = "loadfailed";
            var nf = function(e) {
                    function t(t) {
                        var n = e.call(this, "challenge error for challenge kind ".concat(t.kind)) || this;
                        return n.parameters = t, n
                    }
                    return tG(t, e), t.prototype.match = function(e) {
                        return this.parameters.kind === e.parameters.kind && JSON.stringify(this.parameters.data) === JSON.stringify(e.parameters.data)
                    }, t.prototype.matchAbandoned = function(e) {
                        return this.match(e) && e.parameters.kind === ne.ABANDONED
                    }, t
                }(Error),
                nh = "rblx-challenge-id",
                nm = "rblx-challenge-type",
                nv = "rblx-challenge-metadata",
                nb = function(e, t) {
                    return 403 === e.status && e.headers.has(nh) && e.headers.has(nm) && e.headers.has(nv) && "iframe" === t
                },
                ng = function(e) {
                    var t, n, r, i, a, o, s, u, c, l = e.url,
                        d = e.request,
                        p = e.response,
                        f = e.robloxSiteDomain,
                        h = (a = new URLSearchParams([
                            ["challenge-type", "generic"],
                            ["dark-mode", "true"],
                            ["barista-mode", "true"],
                            ["generic-challenge-type", null != (t = p.headers.get(nm)) ? t : ""],
                            ["generic-challenge-id", null != (n = p.headers.get(nh)) ? n : ""],
                            ["challenge-metadata-json", null != (r = p.headers.get(nv)) ? r : ""],
                            ["origin", null != (i = window.location.hostname.split(".").slice(0, -2).join(".")) ? i : ""]
                        ]), o = new URL("https://www.".concat(f, "/challenge/cdn/hybrid?").concat(a.toString())), (s = document.createElement("iframe")).id = "challenge-frame", s.allowFullscreen = !0, s.setAttribute("allowtransparency", "true"), s.setAttribute("allow", "publickey-credentials-get;publickey-credentials-create"), s.style.cssText = "position: fixed; top: 0; left: 0; width: 100%; height: 100%; visibility: hidden; color-scheme: normal; border: none; z-index: 2147483647;", s.src = o.toString(), s.onload = function() {
                            s.style.visibility = "visible"
                        }, u = s, document && document.body ? document.body.appendChild(u) : null);
                    return new Promise(function(e, t) {
                        window && h && (c = function(n) {
                            var r, i, a, o, s, u, c, f, h, m, v;
                            if (n.data && n.data.genericChallengeResponse) switch (n.data.genericChallengeResponse.type) {
                                case "challengeAbandoned":
                                    t(new nf({
                                        kind: ne.ABANDONED,
                                        data: {
                                            challengeType: null != (r = p.headers.get(nm)) ? r : ""
                                        }
                                    }));
                                    break;
                                case "challengeDisplayed":
                                    break;
                                case "challengeCompleted":
                                    (c = n.data.genericChallengeResponse.data).challengeType && c.metadata ? e((f = c.metadata, fetch(l, tq(tq({}, d), {
                                        headers: tq(tq({}, d.headers), ((h = {})[nh] = null != (m = p.headers.get(nh)) ? m : "", h[nv] = btoa(JSON.stringify(f)), h[nm] = null != (v = p.headers.get(nm)) ? v : "", h))
                                    })))) : t(new nf({
                                        kind: ne.UNKNOWN,
                                        data: {
                                            challengeType: null != (i = p.headers.get(nm)) ? i : ""
                                        }
                                    }));
                                    break;
                                case "challengeInvalidated":
                                    t((c = n.data.genericChallengeResponse.data) && c.challengeType && c.metadata ? new nf({
                                        kind: ne.INVALIDATED,
                                        data: c
                                    }) : new nf({
                                        kind: ne.INVALIDATED,
                                        data: {
                                            challengeType: null != (a = p.headers.get(nm)) ? a : ""
                                        }
                                    }));
                                    break;
                                case "challengeParsed":
                                    !1 === (c = n.data.genericChallengeResponse.data).parsed && t(new nf({
                                        kind: ne.UNKNOWN,
                                        data: {
                                            challengeType: null != (o = p.headers.get(nm)) ? o : ""
                                        }
                                    }));
                                    break;
                                case "challengeInitialized":
                                    !1 === (c = n.data.genericChallengeResponse.data).initialized && t(new nf({
                                        kind: ne.UNKNOWN,
                                        data: {
                                            challengeType: null != (s = p.headers.get(nm)) ? s : ""
                                        }
                                    }));
                                    break;
                                case "challengePageLoaded":
                                    !1 === (c = n.data.genericChallengeResponse.data).pageLoaded && t(new nf({
                                        kind: ne.LOADFAILED,
                                        data: {
                                            challengeType: null != (u = p.headers.get(nm)) ? u : ""
                                        }
                                    }))
                            }
                        }, window.addEventListener("message", c, !1))
                    }).finally(function() {
                        null == h || h.remove(), c && window.removeEventListener("message", c, !1)
                    })
                },
                ny = function() {
                    function e(e, t) {
                        void 0 === t && (t = "iframe"), this.robloxSiteDomain = e, this.genericChallengeMiddlewareType = t
                    }
                    return e.prototype.post = function(e) {
                        var t = e.url,
                            n = e.init,
                            r = e.response;
                        return nb(r, this.genericChallengeMiddlewareType) ? ng({
                            url: t,
                            request: n,
                            response: r,
                            robloxSiteDomain: this.robloxSiteDomain
                        }) : Promise.resolve(r)
                    }, e
                }(),
                nw = "x-csrf-token",
                nE = ["POST", "PATCH", "DELETE", "PUT"],
                nP = function(e) {
                    return 403 === e.status && null !== e.headers.get(nw)
                },
                nS = function() {
                    var e, t = "";
                    try {
                        "u" > typeof window && (t = null != (e = localStorage.getItem(nw)) ? e : "")
                    } catch (e) {
                        console.warn("Error reading localStorage key “".concat(nw, "”:"), e)
                    }
                    return t
                },
                nx = nS(),
                nT = function(e) {
                    try {
                        nx = e, "u" > typeof window && localStorage.setItem(nw, e)
                    } catch (e) {
                        console.warn("Error setting localStorage key “".concat(nw, "”:"), e)
                    }
                },
                nC = function(e) {
                    var t = e.elapsedTime,
                        n = e.url,
                        r = e.status,
                        i = e.schemaPath,
                        a = e.baseUrl;
                    return {
                        eventName: "apiVitals",
                        parameters: tq({
                            elapsedTime: String(t),
                            apiUrl: n,
                            statusCode: String(r)
                        }, void 0 === i ? {} : {
                            schemaPath: a ? "".concat(a.replace(/\/+$/, ""), "/").concat(i.replace(/^\/+/, "")) : i
                        })
                    }
                },
                nN = function() {
                    function e(e, t) {
                        this.unifiedLogger = e, this.baseUrl = t
                    }
                    return e.prototype.post = function(e) {
                        return nP(e.response) || this.unifiedLogger.logApiVitalsEvent(nC({
                            elapsedTime: e.elapsedTime,
                            url: e.url,
                            status: e.response.status,
                            schemaPath: e.schemaPath,
                            baseUrl: this.baseUrl
                        })), Promise.resolve(e.response)
                    }, e
                }(),
                nI = function() {
                    function e() {
                        this.currentToken = nS()
                    }
                    return e.prototype.pre = function(e) {
                        var t = e.url,
                            n = e.init,
                            r = this.currentToken;
                        return n.headers && "object" == (0, et._)(n.headers) && nw in n.headers && (r = n.headers[nw]) && (this.currentToken = r, nT(r)), n.method && nE.includes(n.method) ? Promise.resolve({
                            url: t,
                            init: this.prepareRequestInit(n)
                        }) : Promise.resolve({
                            url: t,
                            init: n
                        })
                    }, e.prototype.post = function(e) {
                        var t = e.fetch,
                            n = e.url,
                            r = e.init,
                            i = e.response;
                        if (nP(i)) {
                            var a = i.headers.get(nw);
                            return this.currentToken = a, nT(a), t(n, this.prepareRequestInit(r))
                        }
                        return Promise.resolve(i)
                    }, e.prototype.prepareRequestInit = function(e) {
                        var t;
                        return tq(tq({}, e), {
                            headers: tq(tq({}, e.headers), ((t = {})[nw] = this.currentToken, t))
                        })
                    }, e
                }(),
                nk = [],
                nD = function(e) {
                    nk = nk.filter(function(t) {
                        return t !== e
                    })
                },
                nA = function(e) {
                    var t = e.url;
                    503 === e.status && nk.forEach(function(e) {
                        return e(t)
                    })
                },
                nR = function() {
                    function e() {}
                    return e.prototype.subscribe = function(e) {
                        return nk.push(e),
                            function() {
                                return nD(e)
                            }
                    }, e.prototype.unsubscribe = function(e) {
                        return nD(e)
                    }, e.prototype.post = function(e) {
                        var t = e.response;
                        return nA(t), Promise.resolve(t)
                    }, e
                }(),
                nM = function() {
                    function e() {}
                    return e.prototype.pre = function(e) {
                        var t = e.url,
                            n = e.init;
                        if (!tQ().envName) return Promise.resolve({
                            url: t,
                            init: n
                        });
                        var r = tq({}, n.headers);
                        return t6(r), Promise.resolve({
                            url: t,
                            init: tq(tq({}, n), {
                                headers: r
                            })
                        })
                    }, e
                }(),
                n_ = new nI,
                nO = new nR,
                nL = [function(e) {
                    return e.captureException ? new ni(e.captureException) : void 0
                }, function(e) {
                    return e.robloxSiteDomain && e.enableBoundAuthToken ? new np(e.robloxSiteDomain, e.boundAuthTokenLoadTimeout, e.boundAuthTokenDataTimeout) : void 0
                }, function(e) {
                    return e.robloxSiteDomain ? new ny(e.robloxSiteDomain, e.genericChallengeMiddlewareType) : void 0
                }, function(e) {
                    return e.unifiedLogger ? new nN(e.unifiedLogger, e.basePath) : void 0
                }, function() {
                    return n_
                }, function() {
                    return nO
                }, function(e) {
                    return e.enableMrRouter ? new nM : void 0
                }],
                nj = function() {
                    function e(e) {
                        void 0 === e && (e = {}), this.configuration = e
                    }
                    return Object.defineProperty(e.prototype, "config", {
                        set: function(e) {
                            this.configuration = e
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "basePath", {
                        get: function() {
                            return this.configuration.basePath
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "fetchApi", {
                        get: function() {
                            return this.configuration.fetchApi || window.fetch.bind(window)
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "middleware", {
                        get: function() {
                            return this.configuration.middleware || []
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "queryParamsStringify", {
                        get: function() {
                            return this.configuration.queryParamsStringify || function e(t, n) {
                                return void 0 === n && (n = ""), Object.keys(t).map(function(r) {
                                    return function t(n, r, i) {
                                        void 0 === i && (i = "");
                                        var a = i + (i.length ? "[".concat(n, "]") : n);
                                        if (er(r, Array)) {
                                            var o = r.map(function(e) {
                                                return encodeURIComponent(String(e))
                                            }).join("&".concat(encodeURIComponent(a), "="));
                                            return "".concat(encodeURIComponent(a), "=").concat(o)
                                        }
                                        return er(r, Set) ? t(n, Array.from(r), i) : er(r, Date) ? "".concat(encodeURIComponent(a), "=").concat(encodeURIComponent(r.toISOString())) : er(r, Object) ? e(r, a) : "".concat(encodeURIComponent(a), "=").concat(encodeURIComponent(String(r)))
                                    }(r, t[r], n)
                                }).filter(function(e) {
                                    return e.length > 0
                                }).join("&")
                            }
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "username", {
                        get: function() {
                            return this.configuration.username
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "password", {
                        get: function() {
                            return this.configuration.password
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "apiKey", {
                        get: function() {
                            var e = this.configuration.apiKey;
                            if (e) return "function" == typeof e ? e : function() {
                                return e
                            }
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "accessToken", {
                        get: function() {
                            var e = this,
                                t = this.configuration.accessToken;
                            if (t) return "function" == typeof t ? t : function() {
                                return tz(e, void 0, void 0, function() {
                                    return tY(this, function(e) {
                                        return [2, t]
                                    })
                                })
                            }
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "headers", {
                        get: function() {
                            return this.configuration.headers
                        },
                        enumerable: !1,
                        configurable: !0
                    }), Object.defineProperty(e.prototype, "credentials", {
                        get: function() {
                            return this.configuration.credentials
                        },
                        enumerable: !1,
                        configurable: !0
                    }), e
                }(),
                nU = new nj,
                nB = function() {
                    function e(e) {
                        void 0 === e && (e = nU);
                        var t = this;
                        this.configuration = e, this.fetchApi = function(e, n, r) {
                            return tz(t, void 0, void 0, function() {
                                var t, i, a, o, s, u, c, l, d, p, f, h, m, v = this;
                                return tY(this, function(b) {
                                    switch (b.label) {
                                        case 0:
                                            t = function(e, t) {
                                                return v.fetchApi(e, t, r)
                                            }, i = {
                                                url: e,
                                                init: n
                                            }, a = 0, o = this.middleware, b.label = 1;
                                        case 1:
                                            return a < o.length ? (m = o[a]).pre ? [4, m.pre(tq({
                                                fetch: t
                                            }, i))] : [3, 3] : [3, 4];
                                        case 2:
                                            i = b.sent() || i, b.label = 3;
                                        case 3:
                                            return a++, [3, 1];
                                        case 4:
                                            s = void 0, u = performance.now(), b.label = 5;
                                        case 5:
                                            return b.trys.push([5, 7, , 12]), [4, (this.configuration.fetchApi || fetch)(i.url, i.init)];
                                        case 6:
                                            return s = b.sent(), c = performance.now(), [3, 12];
                                        case 7:
                                            l = b.sent(), c = performance.now(), d = 0, p = this.middleware, b.label = 8;
                                        case 8:
                                            return d < p.length ? (m = p[d]).onError ? [4, m.onError({
                                                fetch: t,
                                                url: i.url,
                                                init: i.init,
                                                error: l,
                                                response: s ? s.clone() : void 0
                                            })] : [3, 10] : [3, 11];
                                        case 9:
                                            s = b.sent() || s, b.label = 10;
                                        case 10:
                                            return d++, [3, 8];
                                        case 11:
                                            if (void 0 === s) throw er(l, Error) ? new nF(l, "The request failed and the interceptors did not return an alternative response") : l;
                                            return [3, 12];
                                        case 12:
                                            f = 0, h = this.middleware, b.label = 13;
                                        case 13:
                                            return f < h.length ? (m = h[f]).post ? [4, m.post({
                                                fetch: t,
                                                url: i.url,
                                                init: i.init,
                                                response: s.clone(),
                                                elapsedTime: c - u,
                                                schemaPath: r
                                            })] : [3, 15] : [3, 16];
                                        case 14:
                                            s = b.sent() || s, b.label = 15;
                                        case 15:
                                            return f++, [3, 13];
                                        case 16:
                                            return [2, s]
                                    }
                                })
                            })
                        }, this.middleware = e.middleware
                    }
                    return e.prototype.withMiddleware = function() {
                        for (var e, t = [], n = 0; n < arguments.length; n++) t[n] = arguments[n];
                        var r = this.clone();
                        return r.middleware = (e = r.middleware).concat.apply(e, t), r
                    }, e.prototype.withPreMiddleware = function() {
                        for (var e = [], t = 0; t < arguments.length; t++) e[t] = arguments[t];
                        var n = e.map(function(e) {
                            return {
                                pre: e
                            }
                        });
                        return this.withMiddleware.apply(this, n)
                    }, e.prototype.withPostMiddleware = function() {
                        for (var e = [], t = 0; t < arguments.length; t++) e[t] = arguments[t];
                        var n = e.map(function(e) {
                            return {
                                post: e
                            }
                        });
                        return this.withMiddleware.apply(this, n)
                    }, e.prototype.isJsonMime = function(t) {
                        return !!t && e.jsonRegex.test(t)
                    }, e.prototype.request = function(e, t) {
                        return tz(this, void 0, void 0, function() {
                            var n, r, i, a;
                            return tY(this, function(o) {
                                switch (o.label) {
                                    case 0:
                                        return [4, this.createFetchParams(e, t)];
                                    case 1:
                                        return r = (n = o.sent()).url, i = n.init, [4, this.fetchApi(r, i, e.schemaPath)];
                                    case 2:
                                        if ((a = o.sent()) && a.status >= 200 && a.status < 300) return [2, a];
                                        throw new nH(a, "Response from ".concat(a.url, " returned an error code ").concat(a.status))
                                }
                            })
                        })
                    }, e.prototype.createFetchParams = function(e, t) {
                        return tz(this, void 0, void 0, function() {
                            var n, r, i, a, o, s, u, c = this;
                            return tY(this, function(l) {
                                var d, p;
                                switch (l.label) {
                                    case 0:
                                        return n = this.configuration.basePath + e.path, void 0 !== e.query && 0 !== Object.keys(e.query).length && (n += "?" + this.configuration.queryParamsStringify(e.query)), Object.keys(r = Object.assign({}, this.configuration.headers, e.headers)).forEach(function(e) {
                                            return void 0 === r[e] ? delete r[e] : {}
                                        }), i = "function" == typeof t ? t : function() {
                                            return tz(c, void 0, void 0, function() {
                                                return tY(this, function(e) {
                                                    return [2, t]
                                                })
                                            })
                                        }, a = {
                                            method: e.method,
                                            headers: r,
                                            body: e.body,
                                            credentials: this.configuration.credentials
                                        }, s = [tq({}, a)], [4, i({
                                            init: a,
                                            context: e
                                        })];
                                    case 1:
                                        return o = tq.apply(void 0, s.concat([l.sent()])), u = tq(tq({}, o), {
                                            body: (d = o.body, "u" > typeof FormData && er(d, FormData) || er(o.body, URLSearchParams) || (p = o.body, "u" > typeof Blob && er(p, Blob)) ? o.body : JSON.stringify(o.body))
                                        }), [2, {
                                            url: n,
                                            init: u
                                        }]
                                }
                            })
                        })
                    }, e.prototype.clone = function() {
                        var e = new(0, this.constructor)(this.configuration);
                        return e.middleware = this.middleware.slice(), e
                    }, e.jsonRegex = RegExp("^(:?application/json|[^;/ 	]+/[^;/ 	]+[+]json)[ 	]*(:?;.*)?$", "i"), e
                }(),
                nH = function(e) {
                    function t(t, n) {
                        var r = e.call(this, n) || this;
                        return r.response = t, r.name = "ResponseError", r
                    }
                    return tG(t, e), t
                }(Error),
                nF = function(e) {
                    function t(t, n) {
                        var r = e.call(this, n) || this;
                        return r.cause = t, r.name = "FetchError", r
                    }
                    return tG(t, e), t
                }(Error),
                nV = function(e) {
                    function t(t, n) {
                        var r = e.call(this, n) || this;
                        return r.field = t, r.name = "RequiredError", r
                    }
                    return tG(t, e), t
                }(Error);

            function nG(e, t) {
                return null != e[t]
            }
            var nq = function() {
                    function e(e, t) {
                        void 0 === t && (t = function(e) {
                            return e
                        }), this.raw = e, this.transformer = t
                    }
                    return e.prototype.value = function() {
                        return tz(this, void 0, void 0, function() {
                            var e;
                            return tY(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return e = this.transformer, [4, this.raw.json()];
                                    case 1:
                                        return [2, e.apply(this, [t.sent()])]
                                }
                            })
                        })
                    }, e
                }(),
                nz = function() {
                    function e(e) {
                        this.raw = e
                    }
                    return e.prototype.value = function() {
                        return tz(this, void 0, void 0, function() {
                            return tY(this, function(e) {
                                return [2, void 0]
                            })
                        })
                    }, e
                }(),
                nY = ((function(e) {
                    this.raw = e
                }).prototype.value = function() {
                    return tz(this, void 0, void 0, function() {
                        return tY(this, function(e) {
                            switch (e.label) {
                                case 0:
                                    return [4, this.raw.blob()];
                                case 1:
                                    return [2, e.sent()]
                            }
                        })
                    })
                }, (function(e) {
                    this.raw = e
                }).prototype.value = function() {
                    return tz(this, void 0, void 0, function() {
                        return tY(this, function(e) {
                            switch (e.label) {
                                case 0:
                                    return [4, this.raw.text()];
                                case 1:
                                    return [2, e.sent()]
                            }
                        })
                    })
                }, function(e) {
                    function t(t) {
                        void 0 === t && (t = {});
                        var n, r = tq({}, t),
                            i = r.middleware || [];
                        return i.unshift.apply(i, (n = t, nL.map(function(e) {
                            return e(n)
                        }).filter(function(e) {
                            return e
                        }))), r.middleware = i, e.call(this, r) || this
                    }
                    return tG(t, e), t
                }(nj)),
                nK = function(e, t) {
                    return (nK = Object.setPrototypeOf || er({
                        __proto__: []
                    }, Array) && function(e, t) {
                        e.__proto__ = t
                    } || function(e, t) {
                        for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
                    })(e, t)
                };

            function nW(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

                function n() {
                    this.constructor = e
                }
                nK(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
            }

            function nX(e, t, n, r) {
                return new(n || (n = Promise))(function(i, a) {
                    function o(e) {
                        try {
                            u(r.next(e))
                        } catch (e) {
                            a(e)
                        }
                    }

                    function s(e) {
                        try {
                            u(r.throw(e))
                        } catch (e) {
                            a(e)
                        }
                    }

                    function u(e) {
                        var t;
                        e.done ? i(e.value) : (er(t = e.value, n) ? t : new n(function(e) {
                            e(t)
                        })).then(o, s)
                    }
                    u((r = r.apply(e, t || [])).next())
                })
            }

            function nQ(e, t) {
                var n, r, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
                return o.next = s(0), o.throw = s(1), o.return = s(2), "function" == typeof Symbol && (o[Symbol.iterator] = function() {
                    return this
                }), o;

                function s(s) {
                    return function(u) {
                        var c = [s, u];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, c[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & c[0] ? r.return : c[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, c[1])).done) return i;
                            switch (r = 0, i && (c = [2 & c[0], i.value]), c[0]) {
                                case 0:
                                case 1:
                                    i = c;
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
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!i || c[1] > i[0] && c[1] < i[3])) {
                                        a.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && a.label < i[1]) {
                                        a.label = i[1], i = c;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(c);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            c = t.call(e, a)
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
            "function" == typeof SuppressedError && SuppressedError;
            var nZ = "CreditAndDebitCard",
                nJ = "Paypal",
                n$ = "Venmo";

            function n0(e) {
                return e
            }
            var n1 = "CurrencySubscription",
                n2 = "Blackbird",
                n4 = "RobuxSubscription";

            function n3(e) {
                var t;
                return null == (t = e) ? t : {
                    type: t.type,
                    id: t.id
                }
            }

            function n5(e) {
                if (void 0 !== e) return null === e ? null : {
                    type: e.type,
                    id: e.id
                }
            }

            function n6(e) {
                var t;
                return null == (t = e) ? t : {
                    assetId: t.assetId,
                    startTimestampMs: t.startTimestampMs,
                    endTimestampMs: t.endTimestampMs
                }
            }
            var n7 = "Week",
                n8 = "Month",
                n9 = "Year";

            function re(e, t) {
                return null == e ? e : {
                    currencyCode: e.currencyCode,
                    units: e.units,
                    nanos: e.nanos
                }
            }
            var rt = "Braintree";

            function rn(e) {
                return e
            }

            function rr(e) {
                var t, n;
                return null == (t = e) ? t : {
                    offerType: nG(t, "offerType") ? t.offerType : void 0,
                    freeTrialOffer: nG(t, "freeTrialOffer") ? null == (n = t.freeTrialOffer) ? n : {
                        periodType: n.periodType,
                        duration: n.duration,
                        estimatedTrialEndDate: nG(n, "estimatedTrialEndDate") ? null === n.estimatedTrialEndDate ? null : new Date(n.estimatedTrialEndDate) : void 0
                    } : void 0
                }
            }

            function ri(e) {
                var t;
                return null == (t = e) ? t : {
                    tierId: t.tierId,
                    periodIndex: t.periodIndex,
                    discountPercent: t.discountPercent
                }
            }

            function ra(e) {
                var t, n, r, i, a, o, s, u, c;
                return null == (t = e) ? t : {
                    productKey: n3(t.productKey),
                    periodType: t.periodType,
                    periodCount: t.periodCount,
                    localizedPrice: re(t.localizedPrice),
                    localizedPriceDisplayString: t.localizedPriceDisplayString,
                    localizedStrikethroughPrice: re(t.localizedStrikethroughPrice),
                    localizedStrikethroughPriceDisplayString: t.localizedStrikethroughPriceDisplayString,
                    productTypeDetails: null == (n = t.productTypeDetails) ? n : {
                        currencySubscriptionProductDetails: nG(n, "currencySubscriptionProductDetails") ? null == (r = n.currencySubscriptionProductDetails) ? r : {
                            currencyType: r.currencyType,
                            entitledAmountMicros: r.entitledAmountMicros
                        } : void 0,
                        developerSubscriptionProductDetails: nG(n, "developerSubscriptionProductDetails") ? null == (i = n.developerSubscriptionProductDetails) ? i : {
                            universeId: i.universeId,
                            imageAssetId: i.imageAssetId,
                            localizedName: i.localizedName,
                            localizedDescription: i.localizedDescription
                        } : void 0,
                        robloxSubscriptionProductDetails: nG(n, "robloxSubscriptionProductDetails") ? null == (a = n.robloxSubscriptionProductDetails) ? a : {
                            featureConfig: null == (o = a.featureConfig) ? o : {
                                virtualTransactionDiscounts: null === o.virtualTransactionDiscounts ? null : o.virtualTransactionDiscounts.map(ri),
                                isRobuxTransferEnabled: o.isRobuxTransferEnabled,
                                isTradingEnabled: o.isTradingEnabled,
                                isUgcPublishingEnabled: o.isUgcPublishingEnabled,
                                privateServerDiscounts: null === o.privateServerDiscounts ? null : o.privateServerDiscounts.map(ri),
                                currencySubscriptionConfig: null == (s = o.currencySubscriptionConfig) ? s : {
                                    currencyType: s.currencyType,
                                    entitledAmountMicros: s.entitledAmountMicros
                                },
                                coreContentPublishingConfig: null == (u = o.coreContentPublishingConfig) ? u : {
                                    minimumPeriodIndex: u.minimumPeriodIndex
                                },
                                isAppThemesEnabled: o.isAppThemesEnabled,
                                isProfileFrameEnabled: o.isProfileFrameEnabled,
                                isAiBackgroundEnabled: o.isAiBackgroundEnabled,
                                robuxTransferConfig: null == (c = o.robuxTransferConfig) ? c : {
                                    isElevatedLimitEnabled: c.isElevatedLimitEnabled
                                },
                                referralConfig: o.referralConfig
                            }
                        } : void 0
                    },
                    eligibleOffers: t.eligibleOffers.map(rr)
                }
            }

            function ro(e) {
                var t;
                return null == (t = e) ? t : {
                    planChangeId: t.planChangeId,
                    currentSubscriptionProductKey: n3(t.currentSubscriptionProductKey),
                    targetSubscriptionProductKey: n3(t.targetSubscriptionProductKey),
                    status: t.status,
                    scheduledTimestampMs: t.scheduledTimestampMs,
                    createdTimestampMs: t.createdTimestampMs,
                    updatedTimestampMs: t.updatedTimestampMs
                }
            }

            function rs(e) {
                var t;
                return null == (t = e) ? t : {
                    referralId: t.referralId,
                    senderUserId: t.senderUserId,
                    status: t.status,
                    createdTimestampMs: t.createdTimestampMs
                }
            }

            function ru(e) {
                var t, n, r, i, a, o, s;
                return null == (t = e) ? t : {
                    subscriptionId: t.subscriptionId,
                    productKey: n3(t.productKey),
                    periodType: t.periodType,
                    displayPrice: re(t.displayPrice),
                    recurringDisplayPrice: nG(t, "recurringDisplayPrice") ? re(t.recurringDisplayPrice) : void 0,
                    activationTimestampMs: t.activationTimestampMs,
                    paidTenureStartTimestampMs: nG(t, "paidTenureStartTimestampMs") ? t.paidTenureStartTimestampMs : void 0,
                    expirationTimestampMs: t.expirationTimestampMs,
                    nextRenewalTimestampMs: t.nextRenewalTimestampMs,
                    paymentProvider: rn(t.paymentProvider),
                    purchasePlatform: t.purchasePlatform,
                    paymentProfile: null == (n = t.paymentProfile) ? n : {
                        id: n.id,
                        cardInfo: null == (r = n.cardInfo) ? r : {
                            cardNetwork: r.cardNetwork,
                            lastFourDigits: r.lastFourDigits,
                            expirationMonth: r.expirationMonth,
                            expirationYear: r.expirationYear
                        }
                    },
                    activeOffers: t.activeOffers.map(rr),
                    productTypeMembershipDetails: null == (i = t.productTypeMembershipDetails) ? i : {
                        robloxSubscriptionMembershipDetails: nG(i, "robloxSubscriptionMembershipDetails") ? null == (a = i.robloxSubscriptionMembershipDetails) ? a : {
                            features: null == (o = a.features) ? o : {
                                productType: o.productType,
                                virtualTransactionDiscountTierId: o.virtualTransactionDiscountTierId,
                                isRobuxTransferEnabled: o.isRobuxTransferEnabled,
                                isTradingEnabled: o.isTradingEnabled,
                                isUgcPublishingEnabled: o.isUgcPublishingEnabled,
                                privateServerDiscountTierId: o.privateServerDiscountTierId,
                                isCoreContentPublishingEnabled: o.isCoreContentPublishingEnabled,
                                isAppThemesEnabled: o.isAppThemesEnabled,
                                isProfileFrameEnabled: o.isProfileFrameEnabled,
                                isAiBackgroundEnabled: o.isAiBackgroundEnabled,
                                isRobuxTransferElevatedLimitEnabled: o.isRobuxTransferElevatedLimitEnabled
                            },
                            currencySubscriptionBenefit: null == (s = a.currencySubscriptionBenefit) ? s : {
                                currencyType: s.currencyType,
                                entitledAmountMicrosPerGrantingPeriod: s.entitledAmountMicrosPerGrantingPeriod,
                                grantingPeriodType: s.grantingPeriodType
                            }
                        } : void 0
                    },
                    productInfo: ra(t.productInfo)
                }
            }
            var rc = nB;

            function rl() {
                return null !== rc && rc.apply(this, arguments) || this
            }
            nW(rl, rc), rl.prototype.subscriptionEventsClaimEventEasterEggRaw = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    var n, r;
                    return nQ(this, function(i) {
                        switch (i.label) {
                            case 0:
                                return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/events/easter-egg/claim",
                                    schemaPath: "/v2/events/easter-egg/claim",
                                    method: "POST",
                                    headers: r,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            eventType: e.eventType,
                                            subscriptionProductKey: n5(e.subscriptionProductKey)
                                        }
                                    }(e.claimEventEasterEggRequest)
                                }, t)];
                            case 1:
                                return [2, new nq(i.sent(), function(e) {
                                    return null == e ? e : {
                                        status: e.status,
                                        reason: nG(e, "reason") ? e.reason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsClaimEventEasterEgg = function() {
                return nX(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), nQ(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.subscriptionEventsClaimEventEasterEggRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsClaimEventSubscriptionRaw = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    var n, r;
                    return nQ(this, function(i) {
                        switch (i.label) {
                            case 0:
                                return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/events/claim",
                                    schemaPath: "/v2/events/claim",
                                    method: "POST",
                                    headers: r,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            eventType: e.eventType,
                                            subscriptionProductKey: n5(e.subscriptionProductKey)
                                        }
                                    }(e.claimEventSubscriptionRequest)
                                }, t)];
                            case 1:
                                return [2, new nq(i.sent(), function(e) {
                                    return null == e ? e : {
                                        status: e.status,
                                        reason: nG(e, "reason") ? e.reason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsClaimEventSubscription = function() {
                return nX(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), nQ(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.subscriptionEventsClaimEventSubscriptionRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsClaimItemRaw = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    var n, r;
                    return nQ(this, function(i) {
                        switch (i.label) {
                            case 0:
                                return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/events/items/claim",
                                    schemaPath: "/v2/events/items/claim",
                                    method: "POST",
                                    headers: r,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            eventType: e.eventType,
                                            subscriptionProductKey: n5(e.subscriptionProductKey),
                                            assetId: e.assetId
                                        }
                                    }(e.claimItemRequest)
                                }, t)];
                            case 1:
                                return [2, new nq(i.sent(), function(e) {
                                    return null == e ? e : {
                                        status: e.status
                                    }
                                })]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsClaimItem = function() {
                return nX(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), nQ(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.subscriptionEventsClaimItemRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsGetEventEligibilityRaw = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    var n, r;
                    return nQ(this, function(i) {
                        switch (i.label) {
                            case 0:
                                if (null === e.eventType || void 0 === e.eventType) throw new nV("eventType", "Required parameter requestParameters.eventType was null or undefined when calling subscriptionEventsGetEventEligibility.");
                                if (null === e.subscriptionProductType || void 0 === e.subscriptionProductType) throw new nV("subscriptionProductType", "Required parameter requestParameters.subscriptionProductType was null or undefined when calling subscriptionEventsGetEventEligibility.");
                                if (null === e.subscriptionProductId || void 0 === e.subscriptionProductId) throw new nV("subscriptionProductId", "Required parameter requestParameters.subscriptionProductId was null or undefined when calling subscriptionEventsGetEventEligibility.");
                                return n = {}, r = {}, [4, this.request({
                                    path: "/v2/events/{eventType}/products/{subscriptionProductType}/{subscriptionProductId}/eligibility".replace("{".concat("eventType", "}"), encodeURIComponent(String(e.eventType))).replace("{".concat("subscriptionProductType", "}"), encodeURIComponent(String(e.subscriptionProductType))).replace("{".concat("subscriptionProductId", "}"), encodeURIComponent(String(e.subscriptionProductId))),
                                    schemaPath: "/v2/events/{eventType}/products/{subscriptionProductType}/{subscriptionProductId}/eligibility",
                                    method: "GET",
                                    headers: r,
                                    query: n
                                }, t)];
                            case 1:
                                return [2, new nq(i.sent(), function(e) {
                                    return null == e ? e : {
                                        status: e.status,
                                        reason: nG(e, "reason") ? e.reason : void 0
                                    }
                                })]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsGetEventEligibility = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    return nQ(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.subscriptionEventsGetEventEligibilityRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsListEventItemsRaw = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    var n, r;
                    return nQ(this, function(i) {
                        switch (i.label) {
                            case 0:
                                if (null === e.eventType || void 0 === e.eventType) throw new nV("eventType", "Required parameter requestParameters.eventType was null or undefined when calling subscriptionEventsListEventItems.");
                                return n = {}, r = {}, [4, this.request({
                                    path: "/v2/events/{eventType}/items".replace("{".concat("eventType", "}"), encodeURIComponent(String(e.eventType))),
                                    schemaPath: "/v2/events/{eventType}/items",
                                    method: "GET",
                                    headers: r,
                                    query: n
                                }, t)];
                            case 1:
                                return [2, new nq(i.sent(), function(e) {
                                    return null == e ? e : {
                                        items: e.items.map(n6)
                                    }
                                })]
                        }
                    })
                })
            }, rl.prototype.subscriptionEventsListEventItems = function(e, t) {
                return nX(this, void 0, void 0, function() {
                    return nQ(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.subscriptionEventsListEventItemsRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            };
            var rd = function(e) {
                    function t() {
                        return null !== e && e.apply(this, arguments) || this
                    }
                    return nW(t, e), t.prototype.subscriptionsV2CancelSubscriptionPlanChangeRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionId || void 0 === e.subscriptionId) throw new nV("subscriptionId", "Required parameter requestParameters.subscriptionId was null or undefined when calling subscriptionsV2CancelSubscriptionPlanChange.");
                                        return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                            path: "/v2/subscriptions/{subscriptionId}/cancel-plan-change".replace("{".concat("subscriptionId", "}"), encodeURIComponent(String(e.subscriptionId))),
                                            schemaPath: "/v2/subscriptions/{subscriptionId}/cancel-plan-change",
                                            method: "POST",
                                            headers: r,
                                            query: n,
                                            body: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    planChangeId: e.planChangeId
                                                }
                                            }(e.cancelSubscriptionPlanChangeRequest)
                                        }, t)];
                                    case 1:
                                        return [2, new nz(i.sent())]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CancelSubscriptionPlanChange = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2CancelSubscriptionPlanChangeRaw(e, t)];
                                    case 1:
                                        return n.sent(), [2]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CheckSubscriptionReferralEligibilityRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        return n = {}, void 0 !== e.referrerId && (n.referrerId = e.referrerId), r = {}, [4, this.request({
                                            path: "/v2/referral-eligibility",
                                            schemaPath: "/v2/referral-eligibility",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                eligibility: e.eligibility,
                                                ineligibilityReason: nG(e, "ineligibilityReason") ? e.ineligibilityReason : void 0
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CheckSubscriptionReferralEligibility = function() {
                        return nX(this, arguments, void 0, function(e, t) {
                            return void 0 === e && (e = {}), nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2CheckSubscriptionReferralEligibilityRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ClaimSubscriptionProductRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionProductType || void 0 === e.subscriptionProductType) throw new nV("subscriptionProductType", "Required parameter requestParameters.subscriptionProductType was null or undefined when calling subscriptionsV2ClaimSubscriptionProduct.");
                                        if (null === e.subscriptionProductId || void 0 === e.subscriptionProductId) throw new nV("subscriptionProductId", "Required parameter requestParameters.subscriptionProductId was null or undefined when calling subscriptionsV2ClaimSubscriptionProduct.");
                                        return n = {}, void 0 !== e.grantType && (n.grantType = e.grantType), r = {}, [4, this.request({
                                            path: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/claim".replace("{".concat("subscriptionProductType", "}"), encodeURIComponent(String(e.subscriptionProductType))).replace("{".concat("subscriptionProductId", "}"), encodeURIComponent(String(e.subscriptionProductId))),
                                            schemaPath: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/claim",
                                            method: "POST",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent())]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ClaimSubscriptionProduct = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2ClaimSubscriptionProductRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CreateSubscriptionReferralRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        return n = {}, void 0 !== e.referrerId && (n.referrerId = e.referrerId), r = {}, [4, this.request({
                                            path: "/v2/referrals",
                                            schemaPath: "/v2/referrals",
                                            method: "POST",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                referralId: e.referralId
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CreateSubscriptionReferral = function() {
                        return nX(this, arguments, void 0, function(e, t) {
                            return void 0 === e && (e = {}), nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2CreateSubscriptionReferralRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CreateSubscriptionReferralLinkRaw = function(e) {
                        return nX(this, void 0, void 0, function() {
                            var t, n;
                            return nQ(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        return t = {}, n = {}, [4, this.request({
                                            path: "/v2/referral-links",
                                            schemaPath: "/v2/referral-links",
                                            method: "POST",
                                            headers: n,
                                            query: t
                                        }, e)];
                                    case 1:
                                        return [2, new nq(r.sent(), function(e) {
                                            return null == e ? e : {
                                                deepLinkUrl: e.deepLinkUrl
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2CreateSubscriptionReferralLink = function(e) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2CreateSubscriptionReferralLinkRaw(e)];
                                    case 1:
                                        return [4, t.sent().value()];
                                    case 2:
                                        return [2, t.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2GetProductDisplayPriceRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionProductType || void 0 === e.subscriptionProductType) throw new nV("subscriptionProductType", "Required parameter requestParameters.subscriptionProductType was null or undefined when calling subscriptionsV2GetProductDisplayPrice.");
                                        if (null === e.subscriptionProductId || void 0 === e.subscriptionProductId) throw new nV("subscriptionProductId", "Required parameter requestParameters.subscriptionProductId was null or undefined when calling subscriptionsV2GetProductDisplayPrice.");
                                        return n = {}, r = {}, void 0 !== e.robloxPlaceId && null !== e.robloxPlaceId && (r["Roblox-Place-Id"] = String(e.robloxPlaceId)), [4, this.request({
                                            path: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/display-price".replace("{".concat("subscriptionProductType", "}"), encodeURIComponent(String(e.subscriptionProductType))).replace("{".concat("subscriptionProductId", "}"), encodeURIComponent(String(e.subscriptionProductId))),
                                            schemaPath: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/display-price",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                displayPrice: re(e.displayPrice)
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2GetProductDisplayPrice = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2GetProductDisplayPriceRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2GetProductPaymentMetadataRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionProductType || void 0 === e.subscriptionProductType) throw new nV("subscriptionProductType", "Required parameter requestParameters.subscriptionProductType was null or undefined when calling subscriptionsV2GetProductPaymentMetadata.");
                                        if (null === e.subscriptionProductId || void 0 === e.subscriptionProductId) throw new nV("subscriptionProductId", "Required parameter requestParameters.subscriptionProductId was null or undefined when calling subscriptionsV2GetProductPaymentMetadata.");
                                        return n = {}, r = {}, [4, this.request({
                                            path: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/payment-metadata".replace("{".concat("subscriptionProductType", "}"), encodeURIComponent(String(e.subscriptionProductType))).replace("{".concat("subscriptionProductId", "}"), encodeURIComponent(String(e.subscriptionProductId))),
                                            schemaPath: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/payment-metadata",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                paymentMethods: e.paymentMethods.map(n0),
                                                paymentProviders: e.paymentProviders.map(rn)
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2GetProductPaymentMetadata = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2GetProductPaymentMetadataRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2GetSubscriptionProductInfoRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionProductType || void 0 === e.subscriptionProductType) throw new nV("subscriptionProductType", "Required parameter requestParameters.subscriptionProductType was null or undefined when calling subscriptionsV2GetSubscriptionProductInfo.");
                                        if (null === e.subscriptionProductId || void 0 === e.subscriptionProductId) throw new nV("subscriptionProductId", "Required parameter requestParameters.subscriptionProductId was null or undefined when calling subscriptionsV2GetSubscriptionProductInfo.");
                                        return n = {}, void 0 !== e.referrerId && (n.referrerId = e.referrerId), r = {}, [4, this.request({
                                            path: "/v2/products/{subscriptionProductType}/{subscriptionProductId}".replace("{".concat("subscriptionProductType", "}"), encodeURIComponent(String(e.subscriptionProductType))).replace("{".concat("subscriptionProductId", "}"), encodeURIComponent(String(e.subscriptionProductId))),
                                            schemaPath: "/v2/products/{subscriptionProductType}/{subscriptionProductId}",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                subscriptionProductInfo: ra(e.subscriptionProductInfo)
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2GetSubscriptionProductInfo = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2GetSubscriptionProductInfoRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListAvailableSubscriptionProductsRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        return n = {}, void 0 !== e.productType && (n.ProductType = e.productType), void 0 !== e.includePurchased && (n.IncludePurchased = e.includePurchased), void 0 !== e.includeBundles && (n.IncludeBundles = e.includeBundles), void 0 !== e.purchasePlatform && (n.PurchasePlatform = e.purchasePlatform), void 0 !== e.skipEligibilityCheck && (n.SkipEligibilityCheck = e.skipEligibilityCheck), void 0 !== e.grantType && (n.GrantType = e.grantType), void 0 !== e.paymentProvider && (n.PaymentProvider = e.paymentProvider), void 0 !== e.includeExtendedTermProducts && (n.IncludeExtendedTermProducts = e.includeExtendedTermProducts), void 0 !== e.referrerId && (n.ReferrerId = e.referrerId), void 0 !== e.includePlanChanges && (n.IncludePlanChanges = e.includePlanChanges), void 0 !== e.includeUpgrades && (n.IncludeUpgrades = e.includeUpgrades), void 0 !== e.subscriptionId && (n.SubscriptionId = e.subscriptionId), r = {}, [4, this.request({
                                            path: "/v2/products",
                                            schemaPath: "/v2/products",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                productKeys: e.productKeys.map(n3),
                                                products: e.products.map(ra)
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListAvailableSubscriptionProducts = function() {
                        return nX(this, arguments, void 0, function(e, t) {
                            return void 0 === e && (e = {}), nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2ListAvailableSubscriptionProductsRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListSubscriptionPlanChangesRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionId || void 0 === e.subscriptionId) throw new nV("subscriptionId", "Required parameter requestParameters.subscriptionId was null or undefined when calling subscriptionsV2ListSubscriptionPlanChanges.");
                                        return n = {}, void 0 !== e.status && (n.status = e.status), void 0 !== e.pageSize && (n.pageSize = e.pageSize), void 0 !== e.cursor && (n.cursor = e.cursor), r = {}, [4, this.request({
                                            path: "/v2/subscriptions/{subscriptionId}/plan-changes".replace("{".concat("subscriptionId", "}"), encodeURIComponent(String(e.subscriptionId))),
                                            schemaPath: "/v2/subscriptions/{subscriptionId}/plan-changes",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                planChanges: e.planChanges.map(ro),
                                                nextCursor: e.nextCursor,
                                                hasMore: e.hasMore
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListSubscriptionPlanChanges = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2ListSubscriptionPlanChangesRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListSubscriptionReferralsRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        return n = {}, void 0 !== e.status && (n.Status = e.status), void 0 !== e.earliestCreatedTimestampMs && (n.EarliestCreatedTimestampMs = e.earliestCreatedTimestampMs), void 0 !== e.pageSize && (n.PageSize = e.pageSize), void 0 !== e.cursor && (n.Cursor = e.cursor), r = {}, [4, this.request({
                                            path: "/v2/referrals",
                                            schemaPath: "/v2/referrals",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                referrals: e.referrals.map(rs),
                                                nextCursor: e.nextCursor,
                                                hasMore: e.hasMore
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListSubscriptionReferrals = function() {
                        return nX(this, arguments, void 0, function(e, t) {
                            return void 0 === e && (e = {}), nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2ListSubscriptionReferralsRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListSubscriptionsRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        return n = {}, void 0 !== e.productType && (n.ProductType = e.productType), void 0 !== e.expirationTimestampMsStart && (n.ExpirationTimestampMsStart = e.expirationTimestampMsStart), void 0 !== e.expirationTimestampMsEnd && (n.ExpirationTimestampMsEnd = e.expirationTimestampMsEnd), void 0 !== e.cursor && (n.Cursor = e.cursor), void 0 !== e.resultsPerPage && (n.ResultsPerPage = e.resultsPerPage), void 0 !== e.descendingOrder && (n.DescendingOrder = e.descendingOrder), r = {}, [4, this.request({
                                            path: "/v2/user/subscriptions",
                                            schemaPath: "/v2/user/subscriptions",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                subscriptions: e.subscriptions.map(ru),
                                                hasMore: e.hasMore,
                                                cursor: e.cursor
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ListSubscriptions = function() {
                        return nX(this, arguments, void 0, function(e, t) {
                            return void 0 === e && (e = {}), nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2ListSubscriptionsRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2PreparePurchaseV2Raw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionProductType || void 0 === e.subscriptionProductType) throw new nV("subscriptionProductType", "Required parameter requestParameters.subscriptionProductType was null or undefined when calling subscriptionsV2PreparePurchaseV2.");
                                        if (null === e.subscriptionProductId || void 0 === e.subscriptionProductId) throw new nV("subscriptionProductId", "Required parameter requestParameters.subscriptionProductId was null or undefined when calling subscriptionsV2PreparePurchaseV2.");
                                        return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", void 0 !== e.robloxUniverseId && null !== e.robloxUniverseId && (r["Roblox-Universe-Id"] = String(e.robloxUniverseId)), [4, this.request({
                                            path: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/prepare-purchase".replace("{".concat("subscriptionProductType", "}"), encodeURIComponent(String(e.subscriptionProductType))).replace("{".concat("subscriptionProductId", "}"), encodeURIComponent(String(e.subscriptionProductId))),
                                            schemaPath: "/v2/products/{subscriptionProductType}/{subscriptionProductId}/prepare-purchase",
                                            method: "POST",
                                            headers: r,
                                            query: n,
                                            body: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    paymentProvider: e.paymentProvider,
                                                    universeId: e.universeId,
                                                    paymentProviderPurchaseOptions: function(e) {
                                                        if (void 0 !== e) return null === e ? null : {
                                                            stripePurchaseOptions: function(e) {
                                                                if (void 0 !== e) return null === e ? null : {
                                                                    cancelUrlPathName: e.cancelUrlPathName,
                                                                    successUrlPathName: e.successUrlPathName,
                                                                    uiMode: e.uiMode,
                                                                    returnUrlPathName: e.returnUrlPathName
                                                                }
                                                            }(e.stripePurchaseOptions),
                                                            appleAppStorePurchaseOptions: function(e) {
                                                                if (void 0 !== e) return null === e ? null : {
                                                                    providerCountryCode: e.providerCountryCode
                                                                }
                                                            }(e.appleAppStorePurchaseOptions),
                                                            braintreePurchaseOptions: function(e) {
                                                                if (void 0 !== e) return null === e ? null : {
                                                                    paymentMethod: e.paymentMethod
                                                                }
                                                            }(e.braintreePurchaseOptions)
                                                        }
                                                    }(e.paymentProviderPurchaseOptions),
                                                    paymentSessionId: e.paymentSessionId,
                                                    referrerId: e.referrerId
                                                }
                                            }(e.preparePurchaseV2Request)
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            var t, n, r, i, a, o;
                                            return null == e ? e : {
                                                paymentProvider: rn(e.paymentProvider),
                                                providerPurchasePayload: null == (t = e.providerPurchasePayload) ? t : {
                                                    stripePurchasePayload: nG(t, "stripePurchasePayload") ? null == (n = t.stripePurchasePayload) ? n : {
                                                        checkoutUrl: nG(n, "checkoutUrl") ? n.checkoutUrl : void 0,
                                                        clientSecret: nG(n, "clientSecret") ? n.clientSecret : void 0,
                                                        allowSavePaymentMethod: nG(n, "allowSavePaymentMethod") ? n.allowSavePaymentMethod : void 0
                                                    } : void 0,
                                                    appleAppStorePurchasePayload: nG(t, "appleAppStorePurchasePayload") ? null == (r = t.appleAppStorePurchasePayload) ? r : {
                                                        appAccountToken: r.appAccountToken,
                                                        partnerBillingJwtToken: r.partnerBillingJwtToken,
                                                        partnerBillingGenericProductId: r.partnerBillingGenericProductId
                                                    } : void 0,
                                                    googlePlayStorePurchasePayload: nG(t, "googlePlayStorePurchasePayload") ? null == (i = t.googlePlayStorePurchasePayload) ? i : {
                                                        providerProductId: i.providerProductId,
                                                        providerProductType: i.providerProductType,
                                                        chargeRequestId: i.chargeRequestId,
                                                        offerId: nG(i, "offerId") ? i.offerId : void 0
                                                    } : void 0,
                                                    creditBalancePurchasePayload: nG(t, "creditBalancePurchasePayload") ? null == (a = t.creditBalancePurchasePayload) ? a : {
                                                        checkoutUrl: a.checkoutUrl,
                                                        checkoutToken: nG(a, "checkoutToken") ? a.checkoutToken : void 0,
                                                        robloxManagedTax: nG(a, "robloxManagedTax") ? a.robloxManagedTax : void 0,
                                                        requiresBillingAddress: nG(a, "requiresBillingAddress") ? a.requiresBillingAddress : void 0,
                                                        chargeRequestId: nG(a, "chargeRequestId") ? a.chargeRequestId : void 0,
                                                        baseAmount: nG(a, "baseAmount") ? a.baseAmount : void 0,
                                                        taxAmount: nG(a, "taxAmount") ? a.taxAmount : void 0,
                                                        totalAmount: nG(a, "totalAmount") ? a.totalAmount : void 0,
                                                        currencyCode: nG(a, "currencyCode") ? a.currencyCode : void 0
                                                    } : void 0,
                                                    braintreePurchasePayload: nG(t, "braintreePurchasePayload") ? null == (o = t.braintreePurchasePayload) ? o : {
                                                        productToken: o.productToken,
                                                        price: o.price,
                                                        currencyCode: o.currencyCode,
                                                        clientAuthorizationToken: o.clientAuthorizationToken
                                                    } : void 0
                                                },
                                                nativeProviderPurchasePayloadString: e.nativeProviderPurchasePayloadString
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2PreparePurchaseV2 = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2PreparePurchaseV2Raw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2PrepareSubscriptionPlanChangeRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionId || void 0 === e.subscriptionId) throw new nV("subscriptionId", "Required parameter requestParameters.subscriptionId was null or undefined when calling subscriptionsV2PrepareSubscriptionPlanChange.");
                                        return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                            path: "/v2/subscriptions/{subscriptionId}/prepare-plan-change".replace("{".concat("subscriptionId", "}"), encodeURIComponent(String(e.subscriptionId))),
                                            schemaPath: "/v2/subscriptions/{subscriptionId}/prepare-plan-change",
                                            method: "POST",
                                            headers: r,
                                            query: n,
                                            body: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    targetSubscriptionProductKey: n5(e.targetSubscriptionProductKey)
                                                }
                                            }(e.prepareSubscriptionPlanChangeRequest)
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                planChangeId: e.planChangeId
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2PrepareSubscriptionPlanChange = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2PrepareSubscriptionPlanChangeRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ReserveSubscriptionPlanChangeRaw = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            var n, r;
                            return nQ(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.subscriptionId || void 0 === e.subscriptionId) throw new nV("subscriptionId", "Required parameter requestParameters.subscriptionId was null or undefined when calling subscriptionsV2ReserveSubscriptionPlanChange.");
                                        return n = {}, (r = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                            path: "/v2/subscriptions/{subscriptionId}/reserve-plan-change".replace("{".concat("subscriptionId", "}"), encodeURIComponent(String(e.subscriptionId))),
                                            schemaPath: "/v2/subscriptions/{subscriptionId}/reserve-plan-change",
                                            method: "POST",
                                            headers: r,
                                            query: n,
                                            body: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    planChangeId: e.planChangeId
                                                }
                                            }(e.reserveSubscriptionPlanChangeRequest)
                                        }, t)];
                                    case 1:
                                        return [2, new nz(i.sent())]
                                }
                            })
                        })
                    }, t.prototype.subscriptionsV2ReserveSubscriptionPlanChange = function(e, t) {
                        return nX(this, void 0, void 0, function() {
                            return nQ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.subscriptionsV2ReserveSubscriptionPlanChangeRaw(e, t)];
                                    case 1:
                                        return n.sent(), [2]
                                }
                            })
                        })
                    }, t
                }(nB),
                rp = ((r = {}).ANDROID_APP = "isAndroidApp", r.AMAZON_APP = "isAmazonApp", r.IOS_APP = "isIosApp", r.UWP_APP = "isUwpApp", r.XBOX_APP = "isXboxApp", r.UNIVERSAL_APP = "isUniversalApp", r.DESKTOP = "isDesktop", r),
                rf = ((i = {}).SUBSCRIPTION = "Subscription", i.PRIVATE_SERVER = "PrivateServer", i),
                rh = ((a = {}).INVALID = "Invalid", a.MONTH = "Month", a.YEAR = "Year", a),
                rm = ((o = {}).INVALID = "Invalid", o.DESKTOP = "Desktop", o.APPLE = "Apple", o.GOOGLE = "Google", o.INTERNAL = "Internal", o),
                rv = ((s = {})[s.INVALID = 0] = "INVALID", s[s.UNKNOWN = 1] = "UNKNOWN", s[s.INVALID_PRODUCT = 2] = "INVALID_PRODUCT", s[s.PRODUCT_NOT_FOR_SALE = 3] = "PRODUCT_NOT_FOR_SALE", s[s.USER_ALREADY_SUBSCRIBED = 4] = "USER_ALREADY_SUBSCRIBED", s[s.SAVED_CC_REQUIRED = 5] = "SAVED_CC_REQUIRED", s[s.VPC_REQUIRED = 6] = "VPC_REQUIRED", s[s.VPC_PENDING_APPROVAL = 7] = "VPC_PENDING_APPROVAL", s[s.INVALID_INPUT = 8] = "INVALID_INPUT", s[s.PURCHASE_PLATFORM_NOT_SUPPORTED = 9] = "PURCHASE_PLATFORM_NOT_SUPPORTED", s[s.INVALID_SALE_LOCATION = 10] = "INVALID_SALE_LOCATION", s[s.USER_HAS_SPEND_LIMIT_SET = 11] = "USER_HAS_SPEND_LIMIT_SET", s[s.RESTRICTED_USER = 12] = "RESTRICTED_USER", s[s.UNSUPPORTED_LOCALE = 13] = "UNSUPPORTED_LOCALE", s[s.UNAUTHORIZED = 14] = "UNAUTHORIZED", s[s.EXCEED_PARENTAL_SPEND_LIMIT = 15] = "EXCEED_PARENTAL_SPEND_LIMIT", s),
                rb = ((u = {}).INVALID = "Invalid", u.STRIPE = "Stripe", u.APPLEAPPSTORE = "AppleAppStore", u.GOOGLEPLAYSTORE = "GooglePlayStore", u.CREDITBALANCE = "CreditBalance", u.BRAINTREE = "Braintree", u),
                rg = ((c = {}).CANCEL = "cancel", c.RESUBSCRIBE = "resubscribe", c),
                ry = G.EnvironmentUrls.apiGatewayUrl,
                rw = G.EnvironmentUrls.premiumFeaturesApi,
                rE = {
                    url: {
                        getAbuseReportRevampUrl: function(e) {
                            var t = new URLSearchParams({
                                abuseVector: e.abuseVector,
                                submitterId: e.submitterId,
                                targetId: e.targetId,
                                custom: e.custom || ""
                            });
                            return "/report-abuse/?".concat(t.toString())
                        },
                        getSubscriptions: {
                            url: "".concat(ry, "/v1/subscriptions/active-subscription-products"),
                            withCredentials: !0
                        },
                        getSubscriptionStatuses: function(e) {
                            return {
                                url: "".concat(ry, "/v1/subscriptions/statuses?").concat(e.map(function(e) {
                                    return "subscriptionProductTargetKeys=".concat(e)
                                }).join("&")),
                                withCredentials: !0
                            }
                        },
                        getSubscriptionMetadata: {
                            url: "".concat(ry, "/v1/subscriptions/metadata"),
                            withCredentials: !0
                        },
                        getSubscriptionPaymentMethods: function(e) {
                            return {
                                url: "".concat(ry, "/v1/subscriptions/payment-methods/").concat(e),
                                withCredentials: !0
                            }
                        },
                        purchaseSubscription: function(e) {
                            return {
                                url: "".concat(ry, "/v1/subscriptions/prepare-purchase/").concat(e, "/web"),
                                withCredentials: !0
                            }
                        },
                        purchaseWithRobux: function(e) {
                            return {
                                url: "".concat(ry, "/v1/subscriptions/purchase-with-robux/").concat(e),
                                withCredentials: !0
                            }
                        },
                        getUserPremiumSubscription: function(e) {
                            return {
                                url: "".concat(rw, "/v1/users/").concat(e, "/subscriptions/details"),
                                withCredentials: !0
                            }
                        },
                        getUserSubscriptions: {
                            url: "".concat(ry, "/v1/subscriptions/user"),
                            withCredentials: !0
                        },
                        cancelSubscription: function(e) {
                            return {
                                url: "".concat(ry, "/v1/subscriptions/").concat(e, "/cancel"),
                                withCredentials: !0
                            }
                        },
                        cancelPremiumSubscription: function(e) {
                            return {
                                url: "".concat(rw, "/v1/users/").concat(e, "/subscriptions/cancel"),
                                withCredentials: !0
                            }
                        },
                        dismissSubscriptionNotification: function(e) {
                            return {
                                url: "".concat(ry, "/v1/subscriptions/").concat(e, "/dismiss-notification"),
                                withCredentials: !0
                            }
                        },
                        updateSubscriptionPaymentProfile: function(e) {
                            return {
                                withCredentials: !0,
                                url: "".concat(G.EnvironmentUrls.apiGatewayUrl, "/v1/subscriptions/").concat(e, "/payment-methods")
                            }
                        },
                        verifyPaymentProfileCreation: function(e) {
                            return {
                                url: "".concat(ry, "/payments-gateway/v1/payment-profile/by-provider-id/").concat(rb.STRIPE, "/").concat(e),
                                withCredentials: !0
                            }
                        },
                        getSavedPaymentProfiles: function() {
                            return {
                                withCredentials: !0,
                                url: "".concat(G.EnvironmentUrls.apiGatewayUrl, "/payments-gateway/v1/payment-profiles")
                            }
                        },
                        getPaymentProfileSetupUrlConfig: function() {
                            return {
                                withCredentials: !0,
                                url: "".concat(G.EnvironmentUrls.apiGatewayUrl, "/payments-gateway/v1/payment-profile/prepare")
                            }
                        },
                        getStripeEnabledForUserConfig: function() {
                            return {
                                withCredentials: !0,
                                url: "".concat(G.EnvironmentUrls.apiGatewayUrl, "/payments-gateway/v1/stripe/enabled-for-user")
                            }
                        },
                        updatePaymentProfile: function(e) {
                            return {
                                url: "".concat(ry, "/payments-gateway/v1/payment-profile/").concat(e),
                                withCredentials: !0
                            }
                        },
                        submitSafetyEvent: {
                            url: "".concat(ry, "/abuse-reporting/v1/safety-event"),
                            retryable: !0,
                            withCredentials: !0
                        },
                        getUserCreditBalance: function() {
                            return {
                                url: "".concat(ry, "/credit-balance/v1/get-credit-balance"),
                                withCredentials: !0
                            }
                        },
                        getUserBirthdateUrlConfig: function() {
                            return {
                                withCredentials: !0,
                                url: "".concat(G.EnvironmentUrls.usersApi, "/v1/birthdate")
                            }
                        },
                        getSubscriptionResubscribeEligibility: function(e) {
                            return {
                                withCredentials: !0,
                                url: "".concat(ry, "/v1/subscriptions/").concat(e, "/eligibility")
                            }
                        },
                        resubscribeSubscription: function(e) {
                            return {
                                withCredentials: !0,
                                url: "".concat(ry, "/v1/subscriptions/").concat(e, "/resubscribe")
                            }
                        },
                        updateVipServerSubscription: function(e) {
                            return {
                                withCredentials: !0,
                                url: "".concat(G.EnvironmentUrls.gamesApi, "/v1/vip-servers/").concat(e, "/subscription")
                            }
                        }
                    }
                },
                rP = new Map(Object.values(rb).filter(function(e) {
                    return e !== rb.INVALID
                }).map(function(e) {
                    return [e.toLowerCase(), e]
                }));

            function rS(e) {
                var t;
                return rP.get(null != (t = null == e ? void 0 : e.toLowerCase()) ? t : "")
            }

            function rx(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }
            var rT = window.Roblox["core-scripts"].environmentUrls,
                rC = n.n(rT);

            function rN() {
                return null != C || (C = "".concat(rC().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), C
            }
            var rI = function() {},
                rk = function(e, t) {
                    return e << 3 | t
                },
                rD = rk(1, 2),
                rA = rk(2, 2),
                rR = rk(5, 2),
                rM = rk(6, 2),
                r_ = rk(8, 2),
                rO = rk(1, 2),
                rL = rk(2, 1),
                rj = rk(3, 0),
                rU = rk(5, 2);
            rk(1, 2), rk(2, 1), rk(3, 0), rk(4, 2), rk(5, 2), rk(6, 0), rk(8, 2);
            var rB = rk(4, 0),
                rH = rk(6, 2),
                rF = rk(7, 2);
            rk(1, 0), rk(2, 2);
            var rV = rk(1, 2),
                rG = rk(2, 2),
                rq = rk(1, 2);
            rk(1, 2), rk(2, 2), rk(1, 2);
            var rz = new TextEncoder,
                rY = function() {
                    function e() {
                        ei(this, e), z(this, "buf", [])
                    }
                    return ep(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : (0, et._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = rz.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var a, o = t[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                    var s = a.value;
                                    this.buf.push(s)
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

            function rK(e, t, n) {
                var r = new rY;
                return r.writeVarint(rk(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function rW(e) {
                var t = new rY;
                if (t.writeVarint(rO), t.writeString(e.name), t.writeVarint(rL), t.writeDouble(e.value), t.writeVarint(rj), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new rY,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var a, o = Object.entries(e)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) ! function() {
                                var e = Z(a.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = rK(n, rk(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(rR), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var o = rK(n, rk(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(rM), t.writeBytes(o)
                                } else if ((void 0 === r ? "undefined" : (0, et._)(r)) === "bigint") {
                                    var s = rK(n, rk(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(rA), t.writeBytes(s)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var u = rK(n, rk(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(rD), t.writeBytes(u)
                                        } else if (Number.isInteger(r)) {
                                    var c = rK(n, rk(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(rA), t.writeBytes(c)
                                } else {
                                    var l = rK(n, rk(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(r_), t.writeBytes(l)
                                } else {
                                    var d = rK(n, rk(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(rR), t.writeBytes(d)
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
                    t.writeVarint(rU), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function rX(e, t, n) {
                var r = new rY;
                r.writeVarint(rB), r.writeVarint(n);
                var i = !0,
                    a = !1,
                    o = void 0;
                try {
                    for (var s, u = e[Symbol.iterator](); !(i = (s = u.next()).done); i = !0) {
                        var c = s.value;
                        r.writeVarint(rH), r.writeBytes(c)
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
                var l = !0,
                    d = !1,
                    p = void 0;
                try {
                    for (var f, h = t[Symbol.iterator](); !(l = (f = h.next()).done); l = !0) {
                        var m = f.value;
                        r.writeVarint(rF), r.writeBytes(m)
                    }
                } catch (e) {
                    d = !0, p = e
                } finally {
                    try {
                        l || null == h.return || h.return()
                    } finally {
                        if (d) throw p
                    }
                }
                return r.toBytes()
            }

            function rQ(e) {
                var t = new rY;
                t.writeVarint(rV), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(rG), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new rY;
                return r.writeVarint(rq), r.writeBytes(n), r.toBytes()
            }
            var rZ = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function rJ(e) {
                return rZ.test(e)
            }
            var r$ = [],
                r0 = !1,
                r1 = !1;

            function r2(e, t, n) {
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
                        !0 === t || r1 || "u" > typeof document && "hidden" === document.visibilityState ? (n = rQ(rX(i.map(rW), [], a)).buffer, fetch("".concat(rN()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(rI)) : (r = rQ(rX(i.map(rW), [], a)), tj(function() {
                            var e, t, n, i, a, o, s, u, c, l, d, p, f;
                            return tU(this, function(h) {
                                switch (h.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(rI), t.close().catch(rI), n = [], [4, (i = e.readable.getReader()).read()];
                                    case 1:
                                        a = h.sent(), h.label = 2;
                                    case 2:
                                        if (a.done) return [3, 4];
                                        return n.push(a.value), [4, i.read()];
                                    case 3:
                                        return a = h.sent(), [3, 2];
                                    case 4:
                                        o = new Uint8Array(n.reduce(function(e, t) {
                                            return e + t.length
                                        }, 0)), s = 0, u = !0, c = !1, l = void 0;
                                        try {
                                            for (d = n[Symbol.iterator](); !(u = (p = d.next()).done); u = !0) f = p.value, o.set(f, s), s += f.length
                                        } catch (e) {
                                            c = !0, l = e
                                        } finally {
                                            try {
                                                u || null == d.return || d.return()
                                            } finally {
                                                if (c) throw l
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
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(rN()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(rI)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function r4() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = r$[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var a = r.value,
                            o = a.items,
                            s = a.onFlushError,
                            u = o.splice(0);
                        0 !== u.length && r2(u, s, !0)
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

            function r3(e, t) {
                var n, r, i, a = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
                    o = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

                function s(e, n) {
                    if (null == t ? void 0 : t.onError) try {
                        t.onError(e, n)
                    } catch (t) {
                        console.error(e, n, t)
                    } else console.error(e, n)
                }
                if (!rJ(e)) return s('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                        name: e
                    }),
                    function() {};
                if ("function" != typeof BigInt) return function() {};

                function u(t) {
                    s("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                        name: e
                    })
                }
                var c = [];
                return r$.push({
                        items: c,
                        onFlushError: u
                    }), r0 || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                        "hidden" === document.visibilityState && r4()
                    }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                        r1 = !0, r4()
                    }), r0 = !0),
                    function(t, n, r) {
                        var l = "".concat(e, "_").concat(t);
                        if (! function(e, t) {
                                if (!rJ(e)) return !1;
                                if (t) {
                                    var n = !0,
                                        r = !1,
                                        i = void 0;
                                    try {
                                        for (var a, o = Object.keys(t)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                            var s = a.value;
                                            if (!rJ(s)) return !1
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
                            }(l, n)) return void s("@rbx/web-telemetry: invalid event name or attribute key", {
                            name: t,
                            attributes: n
                        });
                        var d = null != r ? r : 1;
                        if (!Number.isFinite(d)) return void s("@rbx/web-telemetry: value must be a finite number", {
                            name: t,
                            attributes: n
                        });
                        var p = n && Object.keys(n).length > 0 ? n : void 0;
                        c.push({
                            name: l,
                            attributes: p,
                            value: d,
                            timestampMs: BigInt(Date.now())
                        }), c.length >= a ? (void 0 !== i && (clearTimeout(i), i = void 0), r2(c.splice(0, a), u)) : void 0 === i && (i = setTimeout(function() {
                            for (i = void 0; c.length > 0;) r2(c.splice(0, a), u)
                        }, o))
                    }
            }
            var r5 = "Subscriptions",
                r6 = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = er(i, Error) ? i.name || "Error" : "UnknownError",
                                o = r ? "".concat(r, "_").concat(e) : e;
                            return rx("captureException", function() {
                                null == n || n(i, {
                                    error_counter: o
                                })
                            }), J(Y({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = Z(n, 2),
                                a = i[0],
                                o = i[1];
                            rx("publish", function() {
                                t(a, o)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = Z(n, 3),
                                o = a[0],
                                s = a[1],
                                u = a[2],
                                c = i(o, J(Y({}, null != s ? s : {}), {
                                    severity: "error"
                                }), u);
                            rx("publish", function() {
                                t(o, c)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = Z(n, 3),
                                o = a[0],
                                s = a[1],
                                u = a[2],
                                c = i(o, J(Y({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), u);
                            rx("publish", function() {
                                t(o, c)
                            })
                        }
                    }
                }({
                    publish: r3(r5)
                }).trackCounter,
                r7 = function(e, t) {
                    return tj(function() {
                        var n, r, i, a, o, s, u, c, l, d, p, f;
                        return tU(this, function(h) {
                            switch (h.label) {
                                case 0:
                                    n = rE.url.getUserSubscriptions, r = [], i = !0, h.label = 1;
                                case 1:
                                    if (!i) return [3, 3];
                                    return d = {
                                        resultsPerPage: 20,
                                        cursor: a,
                                        expirationTimestampMsStart: e ? e.getTime() : 0,
                                        expirationTimestampMsEnd: t ? t.getTime() : 0
                                    }, [4, tF.httpService.get(n, d)];
                                case 2:
                                    return f = (null != (o = null == (u = (p = h.sent()).data) ? void 0 : u.subscriptions) ? o : []).map(function(e) {
                                        var t, n;
                                        return {
                                            subscriptionTargetKey: e.subscriptionTargetKey,
                                            name: e.name,
                                            description: e.description,
                                            subscriptionProviderName: e.subscriptionProviderName,
                                            iconImageAssetId: e.imageAssetId,
                                            price: e.price,
                                            priceInRobux: null != (t = e.priceInRobux) ? t : null,
                                            subscriptionPeriod: e.subscriptionPeriod,
                                            expiration: new Date(e.expirationTimestampMs),
                                            renewal: new Date(e.nextRenewalTimestampMs),
                                            purchasePlatform: e.purchasePlatform,
                                            cardInfo: null != (n = e.paymentProfileCardInfo) ? n : void 0,
                                            providerId: e.providerId,
                                            paymentProvider: rS(e.paymentProvider),
                                            showLowBalanceNotification: e.showLowBalanceNotification,
                                            paymentProfileId: e.paymentProfileId
                                        }
                                    }), r = ec(r).concat(ec(f)), i = null != (s = null == (c = p.data) ? void 0 : c.hasMore) && s, a = null == (l = p.data) ? void 0 : l.cursor, [3, 1];
                                case 3:
                                    return [2, r]
                            }
                        })
                    })()
                },
                r8 = new rd(new nY({
                    basePath: "".concat(G.EnvironmentUrls.apiGatewayUrl, "/subscriptions"),
                    credentials: "include"
                })),
                r9 = function(e) {
                    return tj(function() {
                        var t, n;
                        return tU(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    r6("ListSubscriptionsV2Called", {
                                        productType: e
                                    }), r.label = 1;
                                case 1:
                                    return r.trys.push([1, 3, , 4]), [4, r8.subscriptionsV2ListSubscriptions({
                                        productType: e,
                                        expirationTimestampMsStart: Date.now(),
                                        resultsPerPage: 100
                                    })];
                                case 2:
                                    return n = null != (t = r.sent().subscriptions) ? t : [], r6("ListSubscriptionsV2Succeeded", {
                                        productType: e
                                    }), [2, n];
                                case 3:
                                    return r.sent(), r6("ListSubscriptionsV2Failed", {
                                        productType: e
                                    }), [2, []];
                                case 4:
                                    return [2]
                            }
                        })
                    })()
                },
                ie = {
                    Blackbird: "RBP",
                    RobloxPlus: "RBP",
                    CurrencySubscription: "CUR",
                    DeveloperSubscription: "EXP",
                    Premium: "PRM",
                    RobuxSubscription: "RBX"
                },
                it = function(e, t) {
                    var n = ie[e];
                    return n ? "".concat(n, "-").concat(t) : null
                },
                ir = function(e) {
                    if (e) return {
                        cardNetwork: e.cardNetwork,
                        last4Digits: e.lastFourDigits,
                        expMonth: e.expirationMonth,
                        expYear: e.expirationYear
                    }
                },
                ii = function(e) {
                    var t, n, r;
                    if (null == e) throw Error("mapV2ToUserSubscription: displayPrice is required");
                    return {
                        amount: (null != (t = e.units) ? t : 0) + (null != (n = e.nanos) ? n : 0) / 1e9,
                        currencyCode: null != (r = e.currencyCode) ? r : ""
                    }
                },
                ia = function(e) {
                    var t, n, r, i, a, o, s, u = null != (t = null == (r = e.productTypeMembershipDetails) || null == (n = r.robloxSubscriptionMembershipDetails) ? void 0 : n.currencySubscriptionBenefit) ? t : null;
                    if (u) return u;
                    var c = null == (s = e.productInfo) || null == (o = s.productTypeDetails) || null == (a = o.robloxSubscriptionProductDetails) || null == (i = a.featureConfig) ? void 0 : i.currencySubscriptionConfig;
                    return c && c.entitledAmountMicros > 0 ? {
                        currencyType: c.currencyType,
                        entitledAmountMicrosPerGrantingPeriod: c.entitledAmountMicros,
                        grantingPeriodType: "Month"
                    } : null
                },
                io = function(e) {
                    var t, n, r, i, a, o, s, u, c, l, d, p = null != (t = null == (o = e.productKey) ? void 0 : o.type) ? t : "";
                    return {
                        subscriptionTargetKey: null != (r = it(p, null != (n = null == (s = e.productKey) ? void 0 : s.id) ? n : "")) ? r : "",
                        subscriptionId: e.subscriptionId,
                        name: p,
                        subscriptionProviderName: "Roblox",
                        productType: p || void 0,
                        price: ii(null != (i = e.recurringDisplayPrice) ? i : e.displayPrice),
                        subscriptionPeriod: e.periodType,
                        periodCount: null == (u = e.productInfo) ? void 0 : u.periodCount,
                        expiration: new Date(e.expirationTimestampMs),
                        renewal: new Date(e.nextRenewalTimestampMs ? e.nextRenewalTimestampMs : 0),
                        paymentProvider: rS(e.paymentProvider),
                        cardInfo: ir(null == (c = e.paymentProfile) ? void 0 : c.cardInfo),
                        paymentProfileId: null != (a = null == (l = e.paymentProfile) ? void 0 : l.id) ? a : "",
                        purchasePlatform: e.purchasePlatform,
                        subscriptionOffers: (null == (d = e.activeOffers) ? void 0 : d.length) ? e.activeOffers : void 0,
                        currencySubscriptionBenefit: ia(e)
                    }
                },
                is = n(611),
                iu = n.n(is),
                ic = window.ReactStyleGuide,
                il = window.RobloxThumbnails,
                id = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, et._)(t)))
                            if (Array.isArray(t)) {
                                var a = t.length;
                                for (n = 0; n < a; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                ip = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                ih = H().forwardRef(function(e, t) {
                    var n = eI([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.name,
                        o = r.size,
                        s = r.className,
                        u = (r.children, eC(r, ["name", "size", "className", "children"])),
                        c = Z(i, 1)[0];
                    return H().createElement("span", Y({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: id("grow-0 shrink-0 basis-auto icon", a, ip[void 0 === o ? "Medium" : o], s)
                    }, u))
                });
            ih.displayName = "Icon";
            var im = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                iv = function(e) {
                    var t = e.className;
                    return H().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: id("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                ib = "opacity-[0.5]";
            (0, B.createContext)(null), (0, B.createContext)(null);
            var ig = (0, B.createContext)(null),
                iy = {
                    Small: "XSmall",
                    Medium: "Small",
                    Large: "Medium"
                },
                iw = {
                    Small: ["height-600", "text-label-small"],
                    Medium: ["height-800", "text-label-medium"],
                    Large: ["height-1000", "text-label-medium"]
                },
                iE = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-large"
                },
                iP = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-medium"
                },
                iS = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-large"
                },
                ix = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-medium"
                },
                iT = {
                    Small: "padding-left-xsmall",
                    Medium: "padding-left-[var(--size-150)]",
                    Large: "padding-left-small"
                },
                iC = {
                    Small: "padding-right-[var(--size-150)]",
                    Medium: "padding-right-small",
                    Large: "padding-right-[var(--size-250)]"
                },
                iN = {
                    Standard: "bg-shift-300",
                    Utility: "bg-none"
                },
                iI = {
                    Small: "size-[var(--icon-size-xsmall)]",
                    Medium: "size-[var(--icon-size-small)]",
                    Large: "size-[var(--icon-size-medium)]"
                },
                ik = function(e) {
                    var t = e.iconName,
                        n = e.node,
                        r = e.size;
                    return null != t ? H().createElement(ih, {
                        name: t,
                        size: iy[r]
                    }) : null != n ? H().createElement("span", {
                        className: id("inline-flex items-center justify-center shrink-0", iI[r])
                    }, n) : null
                },
                iD = (0, B.forwardRef)(function(e, t) {
                    var n, r = eI([e, t]),
                        i = r[0],
                        a = r.slice(1),
                        o = i.className,
                        s = i.style,
                        u = i.text,
                        c = i.isDisabled,
                        l = i.size,
                        d = i.variant,
                        p = void 0 === d ? "Standard" : d,
                        f = i.leadingIconName,
                        h = i.leadingIconNode,
                        m = i.trailingIconName,
                        v = i.trailingIconNode,
                        b = eC(i, ["className", "style", "text", "isDisabled", "size", "variant", "leadingIconName", "leadingIconNode", "trailingIconName", "trailingIconNode"]),
                        g = Z(a, 1)[0],
                        y = (0, B.useContext)(ig),
                        w = null != (n = null == y ? void 0 : y.size) ? n : void 0 === l ? "Medium" : l,
                        E = void 0 !== c && c || (null == y ? void 0 : y.isDisabled) || !1,
                        P = null != f || null != h,
                        S = null != m || null != v,
                        x = id(E ? ib : [im, "cursor-pointer"], "relative flex justify-center items-center radius-circle stroke-none", P ? iP[w] : iE[w], S ? ix[w] : iS[w], iw[w], o),
                        T = H().createElement(H().Fragment, null, H().createElement(iv, null), H().createElement(ik, {
                            iconName: f,
                            node: h,
                            size: w
                        }), H().createElement("span", {
                            className: id("padding-y-xsmall text-no-wrap text-truncate-end", P && iT[w], S && iC[w])
                        }, u), H().createElement(ik, {
                            iconName: m,
                            node: v,
                            size: w
                        })),
                        C = Y({
                            textDecoration: "none"
                        }, s);
                    if ("a" === b.as) {
                        b.as;
                        var N = b.href,
                            I = eC(b, ["as", "href"]);
                        return H().createElement("a", J(Y({
                            ref: g
                        }, I), {
                            "aria-disabled": E,
                            href: E ? void 0 : N,
                            className: id(x, iN[p], "content-action-utility"),
                            style: C
                        }), T)
                    }
                    b.as;
                    var k = b.isChecked,
                        D = b.onCheckedChange,
                        A = eC(b, ["as", "isChecked", "onCheckedChange"]);
                    return H().createElement("button", J(Y({
                        ref: g,
                        type: "button"
                    }, A), {
                        className: id(k ? "bg-inverse-surface-0" : iN[p], k ? "content-inverse-emphasis" : "content-action-utility", x),
                        style: C,
                        "aria-pressed": k,
                        disabled: E,
                        onClick: null == D ? void 0 : function() {
                            return D(!k)
                        }
                    }), T)
                });
            z(N = {}, n2.toLowerCase(), n2), z(N, "robloxplus", n2), z(N, n1.toLowerCase(), n1), z(I = {}, n7, "Weekly"), z(I, n8, "Monthly"), z(I, n9, "Yearly"), z(k = {}, n7, "Label.DurationTitleWeekly"), z(k, n8, "Label.DurationTitle"), z(k, n9, "Label.DurationTitleYearly");
            var iA = (z(D = {}, n7, {
                singular: "Label.SubscriptionPeriodWeek",
                plural: "Label.SubscriptionPeriodWeeks"
            }), z(D, n8, {
                singular: "Label.SubscriptionPeriodMonth",
                plural: "Label.SubscriptionPeriodMonths"
            }), z(D, n9, {
                singular: "Label.SubscriptionPeriodYear",
                plural: "Label.SubscriptionPeriodYears"
            }), D);
            z(A = {}, n7, {
                singular: "label.week",
                plural: "label.weeks"
            }), z(A, n8, {
                singular: "Label.month",
                plural: "Label.months"
            }), z(A, n9, {
                singular: "label.year",
                plural: "label.years"
            }), z(R = {}, nZ.toLowerCase(), nZ), z(R, nJ.toLowerCase(), nJ), z(R, n$.toLowerCase(), n$), z(M = {}, nZ, "Stripe"), z(M, nJ, rt), z(M, n$, rt), z(M, "RobloxCredit", "CreditBalance");
            var iR = function(e) {
                    var t, n, r = e.price,
                        i = e.period,
                        a = e.periodCount,
                        o = e.className,
                        s = (0, tD.useTranslation)().translate,
                        u = null != a ? a : 1,
                        c = s((n = null != (t = iA[i]) ? t : iA.Month, 1 === u ? n.singular : n.plural), {
                            periodCount: u
                        }),
                        l = " / ".concat(c).concat("resubscribe" === o ? "." : "");
                    return (0, B.useEffect)(function() {
                        window.dispatchEvent(new CustomEvent("price-tag:render", {
                            detail: {
                                tagClassName: "".concat(o, "-price text-description"),
                                targetSelector: ".".concat(o, "-price-tag")
                            }
                        }))
                    }, [r, o]), (0, U.jsxs)("span", {
                        className: "price-period",
                        children: [(0, U.jsx)("span", {
                            className: "".concat(o, "-price-tag"),
                            "data-amount": r.amount,
                            "data-currency-code": r.currencyCode
                        }), (0, U.jsx)("span", {
                            className: "".concat(o, "-period text-description"),
                            children: l
                        })]
                    })
                },
                iM = function(e) {
                    var t = e.priceInRobux,
                        n = e.totalDiscountAmountInRobux,
                        r = e.isLoading,
                        i = e.freeUntil,
                        a = (0, tD.useTranslation)().translate;
                    if (void 0 !== r && r) return (0, U.jsx)(tM.Skeleton, {
                        animate: !0,
                        variant: "text",
                        width: 120,
                        height: 22
                    });
                    if (!((null != t ? t : 0) > 0) && (null != n ? n : 0) > 0) {
                        var o = i ? a("Label.Subscriptions.FreeWithPlusUntil", {
                            freeExpirationDate: i.toLocaleDateString(void 0, {
                                day: "2-digit",
                                month: "short",
                                year: "numeric"
                            })
                        }) : a("Label.Subscriptions.FreeWithPlus");
                        return (0, U.jsxs)("span", {
                            className: "flex items-center gap-xsmall",
                            children: [(0, U.jsx)(ih, {
                                name: "icon-regular-roblox-plus",
                                size: "Small"
                            }), (0, U.jsx)("span", {
                                children: o
                            })]
                        })
                    }
                    var s = " ".concat(a("Label.Subscriptions.PerMonth"));
                    return (0, U.jsxs)("span", {
                        className: "robux-amount",
                        children: [(0, U.jsx)("span", {
                            className: "icon-robux-16x16"
                        }), (0, U.jsxs)("span", {
                            className: "price-period",
                            children: [(0, U.jsx)("span", {
                                className: "text-robux",
                                children: null == t ? void 0 : t.toString()
                            }), (0, U.jsx)("span", {
                                className: "subscription-period text-description",
                                children: s
                            })]
                        })]
                    })
                },
                i_ = function(e) {
                    var t = e.expiration,
                        n = e.renewal,
                        r = e.productType,
                        i = (0, tD.useTranslation)().translate,
                        a = 0 === n.getTime() || t < n,
                        o = (a ? t : n).toLocaleDateString(void 0, {
                            day: "2-digit",
                            month: "short",
                            year: "numeric"
                        }),
                        s = i(r === n4 ? "Label.Subscriptions.NextChargeAndDelivery" : "Label.Subscriptions.Renews"),
                        u = "".concat(a ? i("Label.Subscriptions.Expires") : s, " ").concat(o);
                    return (0, U.jsx)("span", {
                        className: iu()("subscription-date", "text-description", {
                            "text-alert": a
                        }),
                        children: u
                    })
                },
                iO = ((l = {}).LOW_BALANCE_WARNING = "LowBalanceWarning", l.LOW_BALANCE_GRACE_PERIOD = "LowBalanceGracePeriod", l),
                iL = function(e, t, n) {
                    if (!e) return null;
                    var r = new Date;
                    return t < r && r < n ? "LowBalanceGracePeriod" : "LowBalanceWarning"
                },
                ij = (z(_ = {}, "LowBalanceWarning", "icon-status-alert"), z(_, "LowBalanceGracePeriod", "icon-warning"), _),
                iU = ((d = {}).VISA = "visa", d.DISCOVER = "discover", d.MASTERCARD = "mastercard", d.AMERICANEXPRESS = "americanexpress", d.AMEX = "amex", d.DEBIT = "debitcard", d),
                iB = function(e) {
                    switch (e) {
                        case iU.AMEX:
                        case iU.AMERICANEXPRESS:
                            return "icon-amex";
                        case iU.DISCOVER:
                            return "icon-discover";
                        case iU.MASTERCARD:
                            return "icon-mastercard";
                        case iU.VISA:
                            return "icon-visa";
                        case iU.DEBIT:
                            return "icon-debit";
                        default:
                            return "icon-generic-card"
                    }
                },
                iH = function(e, t, n) {
                    var r = e.find(function(e) {
                        return e.id === t
                    });
                    return void 0 === r && void 0 !== n && void 0 === (r = e.find(function(e) {
                        return e.providerPayload.CardNetwork === n.cardNetwork && e.providerPayload.ExpMonth === n.expMonth && e.providerPayload.ExpYear === n.expYear && e.providerPayload.Last4Digits === n.last4Digits
                    })) ? {
                        id: "restricted",
                        providerPayload: {
                            CardNetwork: n.cardNetwork,
                            ExpMonth: n.expMonth,
                            ExpYear: n.expYear,
                            Last4Digits: n.last4Digits
                        }
                    } : r
                },
                iF = function(e, t, n) {
                    var r = "icon-generic-card";
                    switch (e) {
                        case rm.APPLE:
                        case rp.IOS_APP:
                            r = "icon-apple";
                            break;
                        case rm.GOOGLE:
                        case rp.ANDROID_APP:
                            r = "icon-google";
                            break;
                        case rm.DESKTOP:
                        case rm.INTERNAL:
                        case rp.DESKTOP:
                            if (t) switch (t) {
                                case rb.CREDITBALANCE:
                                    r = "icon-roblox-credit";
                                    break;
                                case rb.BRAINTREE:
                                    r = "icon-paypal";
                                    break;
                                case rb.STRIPE:
                                    n && (r = iB(n.cardNetwork));
                                    break;
                                default:
                                    r = "icon-generic-card"
                            }
                            break;
                        default:
                            r = "icon-generic-card"
                    }
                    return r
                },
                iV = function(e, t) {
                    return 0 === e.getTime() || t <= e
                },
                iG = function(e) {
                    var t;
                    return null != (t = null == e ? void 0 : e.find(function(e) {
                        return "FreeTrial" === e.offerType
                    })) ? t : null
                },
                iq = function(e) {
                    return null !== iG(e)
                },
                iz = function(e) {
                    var t = e.subscriptionName,
                        n = e.subscriptionProviderName,
                        r = e.subscriptionPaymentProvider,
                        i = e.iconImageAssetId,
                        a = e.price,
                        o = e.priceInRobux,
                        s = e.subscriptionPeriod,
                        u = e.periodCount,
                        c = e.expiration,
                        l = e.renewal,
                        d = e.isPremium,
                        p = e.productType,
                        f = e.purchasePlatform,
                        h = e.showLowBalanceNotification,
                        m = void 0 !== h && h,
                        v = e.subscriptionOffers,
                        b = e.onClick,
                        g = (0, tD.useTranslation)().translate,
                        y = Z((0, B.useState)(null), 2),
                        w = y[0],
                        E = y[1],
                        P = Z((0, B.useState)(!1), 2),
                        S = P[0],
                        x = P[1],
                        T = Z((0, B.useState)(""), 2),
                        C = T[0],
                        N = T[1];
                    (0, B.useEffect)(function() {
                        x(null !== w && r === rb.CREDITBALANCE), w && r === rb.CREDITBALANCE && N(ij[w])
                    }, [w, r]), (0, B.useEffect)(function() {
                        E(iL(m, l, c))
                    }, [m, c, l]);
                    var I = null != o && o > 0 || null != a && f !== rm.INTERNAL;
                    return (0, U.jsxs)("button", {
                        className: "subcard-container",
                        onClick: b,
                        type: "button",
                        children: [(0, U.jsx)("div", {
                            className: "subcard-icon-container",
                            children: void 0 !== d && d ? (0, U.jsx)("span", {
                                className: "premium-icon"
                            }) : p === n2 ? (0, U.jsx)(ih, {
                                className: "!size-full",
                                name: "icon-regular-roblox-plus",
                                size: "Large"
                            }) : p === n1 || p === n4 ? (0, U.jsx)(ih, {
                                className: "!size-full",
                                name: "icon-filled-robux",
                                size: "Large"
                            }) : (0, U.jsx)(il.Thumbnail2d, {
                                targetId: void 0 === i ? 0 : i,
                                type: il.ThumbnailTypes.assetThumbnail,
                                imgClassName: "subcard-icon",
                                containerClass: "thumbnail-card-container",
                                altName: t
                            })
                        }), (0, U.jsxs)("div", {
                            className: "subcard-info",
                            children: [(0, U.jsxs)("div", {
                                className: "subcard-info-primary",
                                children: [(0, U.jsx)("span", {
                                    className: "subscription-name font-body",
                                    children: t
                                }), (0, U.jsx)("span", {
                                    className: "subscription-provider text-description",
                                    children: n
                                })]
                            }), (0, U.jsxs)("div", {
                                className: "subcard-info-secondary",
                                children: [null != o && o > 0 ? (0, U.jsx)(iM, {
                                    priceInRobux: o
                                }) : a && f !== rm.INTERNAL ? (0, U.jsx)(iR, {
                                    price: a,
                                    period: s,
                                    periodCount: u,
                                    className: "subscription"
                                }) : (0, U.jsx)(i_, {
                                    expiration: c,
                                    renewal: l,
                                    productType: p
                                }), I && (0, U.jsxs)("div", {
                                    className: "subscription-billing-cycle-info",
                                    children: [(0, U.jsx)(i_, {
                                        expiration: c,
                                        renewal: l,
                                        productType: p
                                    }), iq(v) && (0, U.jsx)(iD, {
                                        as: "button",
                                        isChecked: !1,
                                        size: "Small",
                                        text: g("Label.FreeTrial"),
                                        variant: "Standard"
                                    })]
                                }), !I && iq(v) && (0, U.jsx)(iD, {
                                    as: "button",
                                    isChecked: !1,
                                    size: "Small",
                                    text: g("Label.FreeTrial"),
                                    variant: "Standard"
                                })]
                            })]
                        }), (0, U.jsx)("div", {
                            className: "warning-icon",
                            children: S && (0, U.jsx)("span", {
                                className: C
                            })
                        }), (0, U.jsx)("span", {
                            className: "icon-right more-details"
                        })]
                    })
                },
                iY = function(e) {
                    return e.name.toLowerCase().includes("12 months") || e.name.toLowerCase().includes("annual")
                },
                iK = function(e) {
                    return iY(e) ? rh.YEAR : rh.MONTH
                },
                iW = function(e) {
                    return iY(e) ? "Roblox Annual Premium" : e.name
                },
                iX = "".concat(rC().websiteUrl, "/info/terms"),
                iQ = function(e) {
                    var t, n, r = null != (t = null == (n = e.currencySubscriptionBenefit) ? void 0 : n.entitledAmountMicrosPerGrantingPeriod) ? t : 0;
                    return r > 0 ? r / 1e6 : 0
                },
                iZ = function(e, t) {
                    switch (e.productType) {
                        case n2:
                            var n = iQ(e);
                            return n > 0 ? "Plus ".concat(n) : t("Label.Blackbird");
                        case n1:
                            return t("Label.CurrencySubscription");
                        case n4:
                            var r = t("Label.RobuxSubscription"),
                                i = iQ(e);
                            return i > 0 ? "".concat(r, " ").concat(i, " Robux") : r;
                        default:
                            return e.name
                    }
                },
                iJ = {
                    enforcementStartDate: new Date(0),
                    plusFreePrivateServerCap: 0,
                    displayPlusFreePrivateServers: !1
                },
                i$ = function(e) {
                    var t, n, r;
                    return null != (t = null == (r = e.metadata) || null == (n = r.privateServerSubscriptionTags) ? void 0 : n.includes("RobloxSubscription")) && t
                },
                i0 = function(e) {
                    var t;
                    return (null != (t = e.priceInRobux) ? t : 0) > 0
                },
                i1 = function(e) {
                    return e.expirationDate.getTime() > Date.now()
                },
                i2 = function(e) {
                    var t, n;
                    return (null != (t = e.priceInRobux) ? t : 0) === 0 && (null != (n = e.totalDiscountAmountInRobux) ? n : 0) > 0
                },
                i4 = function(e) {
                    var t, n = (null != (t = e.totalDiscountAmountInRobux) ? t : 0) > 0 && !i$(e);
                    return i1(e) && (i0(e) || n)
                },
                i3 = function(e) {
                    return i1(e) && (i0(e) || i2(e))
                },
                i5 = function(e, t) {
                    var n = e.expirationDate.getTime(),
                        r = t.getTime();
                    if (n >= r) return new Date(n);
                    var i = Math.ceil((r - n) / 2592e6);
                    return new Date(n + 2592e6 * i)
                },
                i6 = function(e) {
                    var t = e.expirationDate,
                        n = e.willRenew,
                        r = e.benefitCapOutcome,
                        i = e.firstRenewalOnOrAfterEnforcement,
                        a = t,
                        o = n ? t : new Date(0);
                    return "expires" === r && void 0 !== i && (a = !n && t < i ? t : i, o = new Date(0)), {
                        expiryDateWithCap: a,
                        renewalDateWithCap: o
                    }
                },
                i7 = function(e, t) {
                    var n = t.plusFreePrivateServerCap,
                        r = e.map(function(e) {
                            return J(Y({}, e), {
                                benefitCapOutcome: "none",
                                firstRenewalOnOrAfterEnforcement: i5(e, t.enforcementStartDate)
                            })
                        }),
                        i = new Map;
                    r.forEach(function(e) {
                        var n;
                        if (i2(e) && (n = t.enforcementStartDate, e.willRenew || e.expirationDate >= n)) {
                            var r, a = null != (r = i.get(e.universeId)) ? r : [];
                            a.push(e), i.set(e.universeId, a)
                        }
                    });
                    var a = new Set,
                        o = !0,
                        s = !1,
                        u = void 0;
                    try {
                        for (var c, l = i.values()[Symbol.iterator](); !(o = (c = l.next()).done); o = !0) {
                            var d = c.value;
                            d.length <= n || d.toSorted(function(e, t) {
                                var n = e.firstRenewalOnOrAfterEnforcement.getTime() - t.firstRenewalOnOrAfterEnforcement.getTime();
                                return 0 !== n ? n : e.privateServerId - t.privateServerId
                            }).slice(0, d.length - n).forEach(function(e) {
                                return a.add(e.privateServerId)
                            })
                        }
                    } catch (e) {
                        s = !0, u = e
                    } finally {
                        try {
                            o || null == l.return || l.return()
                        } finally {
                            if (s) throw u
                        }
                    }
                    return r.map(function(e) {
                        var t = "none";
                        return a.has(e.privateServerId) && (t = i$(e) ? "expires" : "becomesPaid"), J(Y({}, e), {
                            benefitCapOutcome: t
                        })
                    })
                },
                i8 = function(e) {
                    var t = e.privateServer,
                        n = e.isPriceLoading,
                        r = e.onClick,
                        i = (0, tD.useTranslation)().translate,
                        a = i6({
                            expirationDate: t.expirationDate,
                            willRenew: t.willRenew,
                            benefitCapOutcome: t.benefitCapOutcome,
                            firstRenewalOnOrAfterEnforcement: t.firstRenewalOnOrAfterEnforcement
                        }),
                        o = a.expiryDateWithCap,
                        s = a.renewalDateWithCap,
                        u = "becomesPaid" === t.benefitCapOutcome ? t.firstRenewalOnOrAfterEnforcement : void 0,
                        c = i("Label.PrivateServer", {
                            privateServerName: t.name
                        });
                    return (0, U.jsxs)("button", {
                        className: "subcard-container",
                        onClick: r,
                        type: "button",
                        children: [(0, U.jsx)("div", {
                            className: "subcard-icon-container",
                            children: (0, U.jsx)(il.Thumbnail2d, {
                                targetId: t.universeId,
                                type: il.ThumbnailTypes.gameIcon,
                                imgClassName: "subcard-icon",
                                containerClass: "thumbnail-card-container",
                                altName: t.name
                            })
                        }), (0, U.jsxs)("div", {
                            className: "subcard-info",
                            children: [(0, U.jsxs)("div", {
                                className: "subcard-info-primary",
                                children: [(0, U.jsx)("span", {
                                    className: "subscription-name font-body",
                                    children: c
                                }), (0, U.jsx)("span", {
                                    className: "subscription-provider text-description",
                                    children: t.universeName
                                })]
                            }), (0, U.jsxs)("div", {
                                className: "subcard-info-secondary",
                                children: [(0, U.jsx)(iM, {
                                    priceInRobux: t.priceInRobux,
                                    totalDiscountAmountInRobux: t.totalDiscountAmountInRobux,
                                    isLoading: void 0 !== n && n,
                                    freeUntil: u
                                }), (0, U.jsx)(i_, {
                                    expiration: o,
                                    renewal: s
                                })]
                            })]
                        }), (0, U.jsx)("div", {
                            className: "warning-icon"
                        }), (0, U.jsx)("span", {
                            className: "icon-right more-details"
                        })]
                    })
                },
                i9 = function(e) {
                    var t = e.premiumSubscription,
                        n = e.subscriptionList,
                        r = e.emptyText,
                        i = e.resultsPerPage,
                        a = e.currentPage,
                        o = e.onChangePage,
                        s = e.onSelectSubscription,
                        u = e.onSelectPrivateServer,
                        c = e.isPriceLoading,
                        l = void 0 !== c && c,
                        d = (0, tD.useTranslation)().translate,
                        p = (0, B.useMemo)(function() {
                            var e = function(e) {
                                    if (e.type === rf.PRIVATE_SERVER) {
                                        var t = e.privateServer;
                                        return t ? (0, U.jsx)(i8, {
                                            privateServer: t,
                                            isPriceLoading: l,
                                            onClick: u ? function() {
                                                return u(t)
                                            } : void 0
                                        }, t.privateServerId) : null
                                    }
                                    var n = e.subscription;
                                    return n ? (0, U.jsx)(iz, {
                                        subscriptionName: iZ(n, d),
                                        subscriptionProviderName: n.subscriptionProviderName,
                                        subscriptionPaymentProvider: n.paymentProvider,
                                        iconImageAssetId: n.iconImageAssetId,
                                        productType: n.productType,
                                        price: n.price,
                                        priceInRobux: n.priceInRobux,
                                        purchasePlatform: n.purchasePlatform,
                                        subscriptionPeriod: n.subscriptionPeriod,
                                        periodCount: n.periodCount,
                                        expiration: n.expiration,
                                        renewal: n.renewal,
                                        showLowBalanceNotification: n.showLowBalanceNotification,
                                        subscriptionOffers: n.subscriptionOffers,
                                        onClick: s ? function() {
                                            return s(Y({}, n), !1)
                                        } : void 0
                                    }, n.subscriptionTargetKey) : null
                                },
                                r = function(e) {
                                    var t;
                                    return e.type === rf.SUBSCRIPTION && (null == (t = e.subscription) ? void 0 : t.productType) === n2
                                },
                                i = n.filter(r).map(e),
                                a = n.filter(function(e) {
                                    return !r(e)
                                }).map(e),
                                o = t ? (0, U.jsx)(iz, {
                                    subscriptionName: iW(t),
                                    subscriptionProviderName: t.subscriptionProviderName,
                                    price: t.price,
                                    subscriptionPeriod: iK(t),
                                    expiration: new Date(t.expiration),
                                    renewal: new Date(t.renewal),
                                    showLowBalanceNotification: t.showLowBalanceNotification,
                                    isPremium: !0,
                                    onClick: s ? function() {
                                        return s(t, !0)
                                    } : void 0
                                }, "premium") : null;
                            return ec(i).concat([o], ec(a)).filter(function(e) {
                                return null !== e
                            })
                        }, [t, n, s, u, l, d]),
                        f = p.slice((a - 1) * i, Math.min(a * i, p.length)),
                        h = Math.ceil(p.length / i),
                        m = p.length > i ? (0, U.jsx)("div", {
                            className: "overview-pagination-container",
                            children: (0, U.jsx)(ic.Pagination, {
                                current: a,
                                total: h,
                                onChange: o,
                                hasNext: !0
                            })
                        }) : null;
                    return (0, U.jsx)("div", {
                        className: iu()({
                            "no-active": 0 === p.length
                        }),
                        children: p.length > 0 ? (0, U.jsxs)(H().Fragment, {
                            children: [f, m]
                        }) : (0, U.jsx)("span", {
                            className: "text-description",
                            children: r
                        })
                    })
                },
                ae = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                at = H().forwardRef(function(e, t) {
                    var n = eI([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.name,
                        o = r.size,
                        s = r.className,
                        u = (r.children, eC(r, ["name", "size", "className", "children"])),
                        c = Z(i, 1)[0];
                    return H().createElement("span", Y({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: id("grow-0 shrink-0 basis-auto icon", a, ae[void 0 === o ? "Medium" : o], s)
                    }, u))
                });
            at.displayName = "Icon";
            var an = function(e) {
                    var t = e.iconName,
                        n = e.label;
                    return (0, U.jsxs)("div", {
                        className: "gap-x-medium items-center flex flex-row",
                        children: [(0, U.jsx)(at, {
                            name: t,
                            size: "Large"
                        }), (0, U.jsx)("span", {
                            className: "[font-size:var(--font-size-350)]",
                            children: n
                        })]
                    })
                },
                ar = function(e) {
                    var t, n, r = e.featureConfig,
                        i = e.currencySubscriptionBenefit,
                        a = e.freeTrialOffer,
                        o = (0, t_.useTranslation)().translate,
                        s = (t = th(), (0, B.useMemo)(function() {
                            return {
                                dateTime: function(e, n) {
                                    try {
                                        return new Intl.DateTimeFormat(tp(t), n).format(er(e, Date) ? e : new Date(e))
                                    } catch (e) {
                                        return ""
                                    }
                                },
                                number: function(e, n) {
                                    try {
                                        return new Intl.NumberFormat(tp(t), n).format(e)
                                    } catch (t) {
                                        return String(e)
                                    }
                                }
                            }
                        }, [t])),
                        u = (null == a || null == (n = a.freeTrialOffer) ? void 0 : n.periodType) === n7 ? 60 + 7 * a.freeTrialOffer.duration : 60,
                        c = (0, B.useMemo)(function() {
                            var e;
                            return null == (e = r.virtualTransactionDiscounts) ? void 0 : e.find(function(e) {
                                return 0 === e.periodIndex
                            })
                        }, [r]),
                        l = (0, B.useMemo)(function() {
                            var e;
                            return null == (e = r.virtualTransactionDiscounts) ? void 0 : e.filter(function(e) {
                                return e.periodIndex > 0
                            }).reduce(function(e, t) {
                                return null === e || t.periodIndex < e.periodIndex ? t : e
                            }, null)
                        }, [r]);
                    return (0, U.jsxs)("div", {
                        className: "gap-y-xlarge flex flex-col",
                        children: [c && (l ? (0, U.jsx)(an, {
                            iconName: "icon-regular-tag",
                            label: o("Description.Benefit.DiscountV3", {
                                trialUnlockDays: s.number(u)
                            })
                        }) : (0, U.jsx)(an, {
                            iconName: "icon-regular-tag",
                            label: o("Description.Benefit.DiscountBase", {
                                discountPercent: s.number(.01 * c.discountPercent, {
                                    style: "percent"
                                })
                            })
                        })), (0, U.jsx)(an, {
                            iconName: "icon-regular-paint-brush",
                            label: o("Description.Benefit.Customize")
                        }), (0, U.jsx)(an, {
                            iconName: "icon-regular-controller",
                            label: o("Label.BlackbirdPSDiscount")
                        }), i && i.entitledAmountMicrosPerGrantingPeriod > 0 && (0, U.jsx)(an, {
                            iconName: "icon-regular-robux",
                            label: o("Description.Benefit.RobuxStipend", {
                                amount: s.number(Math.round(i.entitledAmountMicrosPerGrantingPeriod / 1e6)),
                                periodType: i.grantingPeriodType
                            })
                        }), r.isRobuxTransferEnabled && (0, U.jsx)(an, {
                            iconName: "icon-regular-robux",
                            label: o("Description.Benefit.RobuxTransfers")
                        }), r.isTradingEnabled && (0, U.jsx)(an, {
                            iconName: "icon-regular-hand-two-arrows-horizontal",
                            label: o("Description.Benefit.TradeResellItems")
                        }), r.isUgcPublishingEnabled && (0, U.jsx)(an, {
                            iconName: "icon-regular-arrow-up-from-landscape-rectangle",
                            label: o("Description.Benefit.PublishItems")
                        })]
                    })
                },
                ai = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                aa = function(e) {
                    var t = e.className;
                    return H().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: id("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                ao = function(e) {
                    var t = e.width,
                        n = e.height;
                    return H().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, H().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                };

            function as(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function au() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = as(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : as(t[e], null)
                        }
                    }
                }
            }

            function ac() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return B.useCallback(au.apply(void 0, ec(t)), t)
            }
            var al = Symbol.for("react.lazy"),
                ad = B[" use ".trim().toString()];

            function ap(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, et._)(e)) === "object" && "$$typeof" in e && e.$$typeof === al && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, et._)(t)) === "object" && null !== t && "then" in t
            }
            var af = ((e = B.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eC(e, ["children"]);
                    if (ap(n) && "function" == typeof ad && (n = ad(n._payload)), B.isValidElement(n)) {
                        var i, a, o, s, u, c = (u = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (u = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            l = function(e, t) {
                                var n = Y({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        a = t[r];
                                    /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = a.apply(void 0, ec(t));
                                        return i.apply(void 0, ec(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = Y({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                }(r);
                                return Y({}, e, n)
                            }(r, n.props);
                        return n.type !== B.Fragment && (l.ref = t ? au(t, c) : c), B.cloneElement(n, l)
                    }
                    return B.Children.count(n) > 1 ? B.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), p = e, (f = B.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eC(e, ["children"]);
                    ap(n) && "function" == typeof ad && (n = ad(n._payload));
                    var i = B.Children.toArray(n),
                        a = i.find(am);
                    if (a) {
                        var o = a.props.children,
                            s = i.map(function(e) {
                                return e !== a ? e : B.Children.count(o) > 1 ? B.Children.only(null) : B.isValidElement(o) ? o.props.children : null
                            });
                        return (0, U.jsx)(p, J(Y({}, r), {
                            ref: t,
                            children: B.isValidElement(o) ? B.cloneElement(o, void 0, s) : null
                        }))
                    }
                    return (0, U.jsx)(p, J(Y({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), f),
                ah = Symbol("radix.slottable");

            function am(e) {
                return B.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ah
            }
            var av = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                ab = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                ag = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                ay = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                aw = (0, B.forwardRef)(function(e, t) {
                    var n = eI([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = r.style,
                        u = r.isDisabled,
                        c = void 0 !== u && u,
                        l = r.isLoading,
                        d = void 0 !== l && l,
                        p = r.icon,
                        f = r.size,
                        h = void 0 === f ? "Large" : f,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        b = r.asChild,
                        g = eC(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        y = Z(i, 1)[0],
                        w = id("foundation-web-button", c ? "opacity-[0.5]" : [ai, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", ab[h], c ? ay[v] : ag[v], o),
                        E = Y({
                            textDecoration: "none"
                        }, s),
                        P = function(e) {
                            return H().createElement(H().Fragment, null, H().createElement(aa, null), d && H().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, H().createElement(ao, {
                                width: av[h],
                                height: av[h]
                            })), H().createElement("span", {
                                className: id("flex items-center min-width-0", "Large" === h || "Medium" === h ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, p && H().createElement(at, {
                                name: p,
                                size: h
                            }), H().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (b) {
                        g.as;
                        var S = eC(g, ["as"]),
                            x = H().Children.only(a);
                        return H().createElement(af, J(Y({
                            ref: y
                        }, S), {
                            className: w,
                            style: E,
                            "aria-disabled": c || void 0
                        }), H().cloneElement(x, {}, P(x.props.children)))
                    }
                    if ("a" === g.as) {
                        g.as;
                        var T = g.href,
                            C = eC(g, ["as", "href"]);
                        return H().createElement("a", J(Y({
                            ref: y
                        }, C), {
                            "aria-disabled": c,
                            href: c ? void 0 : T,
                            className: w,
                            style: E
                        }), P(a))
                    }
                    g.as;
                    var N = eC(g, ["as"]);
                    return H().createElement("button", J(Y({
                        ref: y,
                        type: "button"
                    }, N), {
                        disabled: c,
                        className: w,
                        style: E
                    }), P(a))
                }),
                aE = function(e) {
                    var t, n = e.title,
                        r = e.body,
                        i = e.equipText,
                        a = e.onEquip,
                        o = e.onItemDetailsClick,
                        s = null != o;
                    return (0, U.jsxs)("div", {
                        "aria-label": s ? n : void 0,
                        className: "bg-shift-200 radius-medium padding-medium gap-medium width-full flex items-center ".concat(s ? "hover:bg-surface-100 cursor-pointer" : ""),
                        role: s ? "button" : void 0,
                        tabIndex: s ? 0 : void 0,
                        onClick: o,
                        onKeyDown: s ? function(e) {
                            e.target === e.currentTarget && ("Enter" === e.key || " " === e.key) && (e.preventDefault(), null == o || o())
                        } : void 0,
                        children: [(0, U.jsx)("div", {
                            className: "radius-medium size-[50px] shrink-0 overflow-hidden",
                            children: (0, U.jsx)("img", {
                                alt: n,
                                className: "size-full object-cover",
                                src: "string" == typeof(t = "https://images.rbxcdn.com/edf7aeadb32b5c26.png") ? t : t.src
                            })
                        }), (0, U.jsxs)("div", {
                            className: "min-width-0 grow-1 shrink-1 flex basis-0 flex-col justify-center",
                            children: [(0, U.jsx)("span", {
                                className: "text-title-medium content-emphasis",
                                children: n
                            }), (0, U.jsx)("span", {
                                className: "text-body-medium content-default",
                                children: r
                            })]
                        }), null != i && null != a && (0, U.jsx)(aw, {
                            className: "shrink-0",
                            size: "Medium",
                            variant: "Standard",
                            onClick: function(e) {
                                e.stopPropagation(), null == a || a()
                            },
                            children: i
                        })]
                    })
                },
                aP = function(e) {
                    var t = e.title,
                        n = e.body;
                    return (0, U.jsxs)("div", {
                        className: "bg-shift-200 radius-medium padding-medium gap-medium width-full flex items-center",
                        children: [(0, U.jsx)("div", {
                            className: "radius-medium size-[50px] shrink-0 flex items-center justify-center",
                            children: (0, U.jsx)(at, {
                                className: "!size-900",
                                name: "icon-regular-roblox-plus"
                            })
                        }), (0, U.jsxs)("div", {
                            className: "min-width-0 grow-1 shrink-1 flex basis-0 flex-col justify-center",
                            children: [(0, U.jsx)("span", {
                                className: "text-title-medium content-emphasis",
                                children: t
                            }), (0, U.jsx)("span", {
                                className: "text-body-medium content-default",
                                children: n
                            })]
                        })]
                    })
                },
                aS = new Set(["_self", "_parent", "_top"]),
                ax = {
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                aT = {
                    Standard: "content-emphasis",
                    Emphasis: "content-emphasis",
                    Inverse: "content-inverse-default"
                },
                aC = (0, B.forwardRef)(function(e, t) {
                    var n, r, i, a = eI([e, t]),
                        o = a[0],
                        s = a.slice(1),
                        u = o.children,
                        c = o.className,
                        l = o.size,
                        d = o.color,
                        p = o.variant,
                        f = o.underline,
                        h = void 0 === f ? "hover" : f,
                        m = o.isExternal,
                        v = o.asChild,
                        b = eC(o, ["children", "className", "size", "color", "variant", "underline", "isExternal", "asChild"]),
                        g = Z(s, 1)[0],
                        y = (n = null != (i = b.as) ? i : "a", r = "button" === b.as ? void 0 : b.target, void 0 !== m ? m : "button" !== n && void 0 !== r && !aS.has(r)),
                        w = id("foundation-web-link", "button" === b.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === (void 0 === p ? "Standalone" : p) || y) && "inline-flex items-center gap-xsmall", void 0 !== l && ax[l], aT[void 0 === d ? "Emphasis" : d], "always" === h ? "underline" : "no-underline", "hover" === h && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", c),
                        E = y ? H().createElement("span", {
                            "aria-hidden": !0,
                            "data-testid": "foundation-web-icon",
                            className: id("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
                        }) : null;
                    if (v) {
                        b.as;
                        var P = eC(b, ["as"]),
                            S = H().Children.only(u);
                        return H().isValidElement(S) ? H().createElement(af, J(Y({
                            ref: g
                        }, P), {
                            className: w
                        }), H().cloneElement(S, {}, H().createElement(H().Fragment, null, S.props.children, E))) : null
                    }
                    if ("button" === b.as) {
                        b.as;
                        var x = b.type,
                            T = eC(b, ["as", "type"]);
                        return H().createElement("button", J(Y({
                            ref: g,
                            type: null != x ? x : "button"
                        }, T), {
                            className: w
                        }), u, E)
                    }
                    b.as;
                    var C = eC(b, ["as"]);
                    return H().createElement("a", J(Y({
                        ref: g
                    }, C), {
                        className: w
                    }), u, E)
                });
            aC.displayName = "Link";
            var aN = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                aI = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                ak = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        a = eC(e, ["variant", "size", "isCircular", "className"]);
                    return H().createElement("button", Y({
                        type: "button",
                        className: id("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", ai, aI[t], aN[n], r && "radius-circle", i)
                    }, a), H().createElement(aa, null), H().createElement(at, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function aD(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function aA() {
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
                            return Y({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return B.useMemo(function() {
                            return z({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var aR = (null == (O = globalThis) ? void 0 : O.document) ? B.useLayoutEffect : function() {},
                aM = B[" useId ".trim().toString()] || function() {},
                a_ = 0;

            function aO(e) {
                var t = Z(B.useState(aM()), 2),
                    n = t[0],
                    r = t[1];
                return aR(function() {
                    e || r(function(e) {
                        return null != e ? e : String(a_++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function aL(e) {
                var t = B.useRef(e);
                return B.useEffect(function() {
                    t.current = e
                }), B.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(ec(r)))
                    }
                }, [])
            }
            var aj = window.RadixUI["react-dismissable-layer"],
                aU = window.RadixUI["react-focus-scope"];

            function aB(e) {
                var t, n, r = (t = e, (n = B.forwardRef(function(e, t) {
                        var n = e.children,
                            r = eC(e, ["children"]);
                        if (B.isValidElement(n)) {
                            var i, a, o, s, u, c = (u = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (u = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                l = function(e, t) {
                                    var n = Y({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            a.apply(void 0, ec(t)), i.apply(void 0, ec(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = Y({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                    }(r);
                                    return Y({}, e, n)
                                }(r, n.props);
                            return n.type !== B.Fragment && (l.ref = t ? au(t, c) : c), B.cloneElement(n, l)
                        }
                        return B.Children.count(n) > 1 ? B.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = B.forwardRef(function(e, t) {
                        var n = e.children,
                            i = eC(e, ["children"]),
                            a = B.Children.toArray(n),
                            o = a.find(aF);
                        if (o) {
                            var s = o.props.children,
                                u = a.map(function(e) {
                                    return e !== o ? e : B.Children.count(s) > 1 ? B.Children.only(null) : B.isValidElement(s) ? s.props.children : null
                                });
                            return (0, U.jsx)(r, J(Y({}, i), {
                                ref: t,
                                children: B.isValidElement(s) ? B.cloneElement(s, void 0, u) : null
                            }))
                        }
                        return (0, U.jsx)(r, J(Y({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var aH = Symbol("radix.slottable");

            function aF(e) {
                return B.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === aH
            }
            var aV = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = aB("Primitive.".concat(t)),
                        r = B.forwardRef(function(e, r) {
                            var i = e.asChild,
                                a = eC(e, ["asChild"]),
                                o = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, U.jsx)(o, J(Y({}, a), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), J(Y({}, e), z({}, t, r))
                }, {}),
                aG = B.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        a = eC(e, ["container"]),
                        o = Z(B.useState(!1), 2),
                        s = o[0],
                        u = o[1];
                    aR(function() {
                        return u(!0)
                    }, []);
                    var c = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return c ? V().createPortal((0, U.jsx)(aV.div, J(Y({}, a), {
                        ref: t
                    })), c) : null
                });
            aG.displayName = "Portal";
            var aq = function(e) {
                var t, n, r, i, a, o, s, u, c, l, d, p, f, h, m, v, b, g = e.present,
                    y = e.children,
                    w = (t = g, a = (i = Z(B.useState(), 2))[0], o = i[1], s = B.useRef({}), u = B.useRef(t), c = B.useRef("none"), d = (l = Z((n = t ? "mounted" : "unmounted", r = {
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
                    }, B.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], p = l[1], B.useEffect(function() {
                        var e = az(s.current);
                        c.current = "mounted" === d ? e : "none"
                    }, [d]), aR(function() {
                        var e = s.current,
                            n = u.current;
                        if (n !== t) {
                            var r = c.current,
                                i = az(e);
                            t ? p("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? p("UNMOUNT") : n && r !== i ? p("ANIMATION_OUT") : p("UNMOUNT"), u.current = t
                        }
                    }, [t, p]), aR(function() {
                        if (a) {
                            var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = az(s.current).includes(e.animationName);
                                    if (e.target === a && r && (p("ANIMATION_END"), !u.current)) {
                                        var i = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === a && (c.current = az(s.current))
                                };
                            return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                                }
                        }
                        p("ANIMATION_END")
                    }, [a, p]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: B.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), o(e)
                        }, [])
                    }),
                    E = "function" == typeof y ? y({
                        present: w.isPresent
                    }) : B.Children.only(y),
                    P = ac(w.ref, (b = (v = null == (h = Object.getOwnPropertyDescriptor((f = E).props, "ref")) ? void 0 : h.get) && "isReactWarning" in v && v.isReactWarning) ? f.ref : (b = (v = null == (m = Object.getOwnPropertyDescriptor(f, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? f.props.ref : f.props.ref || f.ref);
                return "function" == typeof y || w.isPresent ? B.cloneElement(E, {
                    ref: P
                }) : null
            };

            function az(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            aq.displayName = "Presence";
            var aY = window.RadixUI["react-focus-guards"],
                aK = function() {
                    return (aK = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function aW(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var aX = "right-scroll-bar-position",
                aQ = "width-before-scroll-bar";

            function aZ(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var aJ = "u" > typeof window ? B.useLayoutEffect : B.useEffect,
                a$ = new WeakMap,
                a0 = (void 0 === h && (h = {}), (void 0 === m && (m = function(e) {
                    return e
                }), v = [], b = !1, g = {
                    read: function() {
                        if (b) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return v.length ? v[v.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = m(e, b);
                        return v.push(t),
                            function() {
                                v = v.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (b = !0; v.length;) {
                            var t = v;
                            v = [], t.forEach(e)
                        }
                        v = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return v
                            }
                        }
                    },
                    assignMedium: function(e) {
                        b = !0;
                        var t = [];
                        if (v.length) {
                            var n = v;
                            v = [], n.forEach(e), t = v
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), v = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), v
                            }
                        }
                    }
                }).options = aK({
                    async: !0,
                    ssr: !1
                }, h), g),
                a1 = function() {},
                a2 = B.forwardRef(function(e, t) {
                    var n, r, i, a, o = B.useRef(null),
                        s = B.useState({
                            onScrollCapture: a1,
                            onWheelCapture: a1,
                            onTouchMoveCapture: a1
                        }),
                        u = s[0],
                        c = s[1],
                        l = e.forwardProps,
                        d = e.children,
                        p = e.className,
                        f = e.removeScrollBar,
                        h = e.enabled,
                        m = e.shards,
                        v = e.sideCar,
                        b = e.noRelative,
                        g = e.noIsolation,
                        y = e.inert,
                        w = e.allowPinchZoom,
                        E = e.as,
                        P = e.gapMode,
                        S = aW(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        x = (n = [o, t], r = function(e) {
                            return n.forEach(function(t) {
                                return aZ(t, e)
                            })
                        }, (i = (0, B.useState)(function() {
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
                        })[0]).callback = r, a = i.facade, aJ(function() {
                            var e = a$.get(a);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = a.current;
                                t.forEach(function(e) {
                                    r.has(e) || aZ(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || aZ(e, i)
                                })
                            }
                            a$.set(a, n)
                        }, [n]), a),
                        T = aK(aK({}, S), u);
                    return B.createElement(B.Fragment, null, h && B.createElement(v, {
                        sideCar: a0,
                        removeScrollBar: f,
                        shards: m,
                        noRelative: b,
                        noIsolation: g,
                        inert: y,
                        setCallbacks: c,
                        allowPinchZoom: !!w,
                        lockRef: o,
                        gapMode: P
                    }), l ? B.cloneElement(B.Children.only(d), aK(aK({}, T), {
                        ref: x
                    })) : B.createElement(void 0 === E ? "div" : E, aK({}, T, {
                        className: p,
                        ref: x
                    }), d))
                });
            a2.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, a2.classNames = {
                fullWidth: aQ,
                zeroRight: aX
            };
            var a4 = function(e) {
                var t = e.sideCar,
                    n = aW(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return B.createElement(r, aK({}, n))
            };
            a4.isSideCarExport = !0;
            var a3 = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = L || n.nc;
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
                a5 = function() {
                    var e = a3();
                    return function(t, n) {
                        B.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                a6 = function() {
                    var e = a5();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                a7 = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                a8 = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                a9 = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [a8(n), a8(r), a8(i)]
                },
                oe = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return a7;
                    var t = a9(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                ot = a6(),
                on = "data-scroll-locked",
                or = function(e, t, n, r) {
                    var i = e.left,
                        a = e.top,
                        o = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(on, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(a, "px;\n    padding-right: ").concat(o, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(aX, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(aQ, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(aX, " .").concat(aX, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(aQ, " .").concat(aQ, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(on, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                oi = function() {
                    var e = parseInt(document.body.getAttribute(on) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                oa = function() {
                    B.useEffect(function() {
                        return document.body.setAttribute(on, (oi() + 1).toString()),
                            function() {
                                var e = oi() - 1;
                                e <= 0 ? document.body.removeAttribute(on) : document.body.setAttribute(on, e.toString())
                            }
                    }, [])
                },
                oo = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    oa();
                    var a = B.useMemo(function() {
                        return oe(i)
                    }, [i]);
                    return B.createElement(ot, {
                        styles: or(a, !t, i, n ? "" : "!important")
                    })
                },
                os = !1;
            if ("u" > typeof window) try {
                var ou = Object.defineProperty({}, "passive", {
                    get: function() {
                        return os = !0, !0
                    }
                });
                window.addEventListener("test", ou, ou), window.removeEventListener("test", ou, ou)
            } catch (e) {
                os = !1
            }
            var oc = !!os && {
                    passive: !1
                },
                ol = function(e, t) {
                    if (!er(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                od = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && er(r, ShadowRoot) && (r = r.host), op(e, r)) {
                            var i = of(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                op = function(e, t) {
                    return "v" === e ? ol(t, "overflowY") : ol(t, "overflowX")
                },
                of = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                oh = function(e, t, n, r, i) {
                    var a, o = (a = window.getComputedStyle(t).direction, "h" === e && "rtl" === a ? -1 : 1),
                        s = o * r,
                        u = n.target,
                        c = t.contains(u),
                        l = !1,
                        d = s > 0,
                        p = 0,
                        f = 0;
                    do {
                        if (!u) break;
                        var h = of(e, u),
                            m = h[0],
                            v = h[1] - h[2] - o * m;
                        (m || v) && op(e, u) && (p += v, f += m);
                        var b = u.parentNode;
                        u = b && b.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? b.host : b
                    } while (!c && u !== document.body || c && (t.contains(u) || t === u));
                    return d && (i && 1 > Math.abs(p) || !i && s > p) ? l = !0 : !d && (i && 1 > Math.abs(f) || !i && -s > f) && (l = !0), l
                },
                om = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                ov = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                ob = function(e) {
                    return e && "current" in e ? e.current : e
                },
                og = 0,
                oy = [],
                ow = (y = function(e) {
                    var t = B.useRef([]),
                        n = B.useRef([0, 0]),
                        r = B.useRef(),
                        i = B.useState(og++)[0],
                        a = B.useState(a6)[0],
                        o = B.useRef(e);
                    B.useEffect(function() {
                        o.current = e
                    }, [e]), B.useEffect(function() {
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
                    var s = B.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !o.current.allowPinchZoom;
                            var i, a = om(e),
                                s = n.current,
                                u = "deltaX" in e ? e.deltaX : s[0] - a[0],
                                c = "deltaY" in e ? e.deltaY : s[1] - a[1],
                                l = e.target,
                                d = Math.abs(u) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === l.type) return !1;
                            var p = od(d, l);
                            if (!p) return !0;
                            if (p ? i = d : (i = "v" === d ? "h" : "v", p = od(d, l)), !p) return !1;
                            if (!r.current && "changedTouches" in e && (u || c) && (r.current = i), !i) return !0;
                            var f = r.current || i;
                            return oh(f, t, e, "h" === f ? u : c, !0)
                        }, []),
                        u = B.useCallback(function(e) {
                            if (oy.length && oy[oy.length - 1] === a) {
                                var n = "deltaY" in e ? ov(e) : om(e),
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
                                    (i.length > 0 ? s(e, i[0]) : !o.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = B.useCallback(function(e, n, r, i) {
                            var a = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) er(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(a), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== a
                                })
                            }, 1)
                        }, []),
                        l = B.useCallback(function(e) {
                            n.current = om(e), r.current = void 0
                        }, []),
                        d = B.useCallback(function(t) {
                            c(t.type, ov(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        p = B.useCallback(function(t) {
                            c(t.type, om(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    B.useEffect(function() {
                        return oy.push(a), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: p
                            }), document.addEventListener("wheel", u, oc), document.addEventListener("touchmove", u, oc), document.addEventListener("touchstart", l, oc),
                            function() {
                                oy = oy.filter(function(e) {
                                    return e !== a
                                }), document.removeEventListener("wheel", u, oc), document.removeEventListener("touchmove", u, oc), document.removeEventListener("touchstart", l, oc)
                            }
                    }, []);
                    var f = e.removeScrollBar,
                        h = e.inert;
                    return B.createElement(B.Fragment, null, h ? B.createElement(a, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, f ? B.createElement(oo, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, a0.useMedium(y), a4),
                oE = B.forwardRef(function(e, t) {
                    return B.createElement(a2, aK({}, e, {
                        ref: t,
                        sideCar: ow
                    }))
                });
            oE.classNames = a2.classNames;
            var oP = new WeakMap,
                oS = new WeakMap,
                ox = {},
                oT = 0,
                oC = function(e) {
                    return e && (e.host || oC(e.parentNode))
                },
                oN = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = oC(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    ox[n] || (ox[n] = new WeakMap);
                    var a = ox[n],
                        o = [],
                        s = new Set,
                        u = new Set(i),
                        c = function(e) {
                            !e || s.has(e) || (s.add(e), c(e.parentNode))
                        };
                    i.forEach(c);
                    var l = function(e) {
                        !e || u.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (s.has(e)) l(e);
                            else try {
                                var t = e.getAttribute(r),
                                    i = null !== t && "false" !== t,
                                    u = (oP.get(e) || 0) + 1,
                                    c = (a.get(e) || 0) + 1;
                                oP.set(e, u), a.set(e, c), o.push(e), 1 === u && i && oS.set(e, !0), 1 === c && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return l(t), s.clear(), oT++,
                        function() {
                            o.forEach(function(e) {
                                var t = oP.get(e) - 1,
                                    i = a.get(e) - 1;
                                oP.set(e, t), a.set(e, i), t || (oS.has(e) || e.removeAttribute(r), oS.delete(e)), i || e.removeAttribute(n)
                            }), --oT || (oP = new WeakMap, oP = new WeakMap, oS = new WeakMap, ox = {})
                        }
                },
                oI = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), oN(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                ok = "Dialog",
                oD = Z(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return B.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return B.useMemo(function() {
                                    return z({}, "__scope".concat(e), J(Y({}, n), z({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = B.createContext(r),
                            a = n.length;
                        n = ec(n).concat([r]);
                        var o = function(t) {
                            var n, r = t.scope,
                                o = t.children,
                                s = eC(t, ["scope", "children"]),
                                u = (null == r || null == (n = r[e]) ? void 0 : n[a]) || i,
                                c = B.useMemo(function() {
                                    return s
                                }, Object.values(s));
                            return (0, U.jsx)(u.Provider, {
                                value: c,
                                children: o
                            })
                        };
                        return o.displayName = t + "Provider", [o, function(n, o) {
                            var s, u = (null == o || null == (s = o[e]) ? void 0 : s[a]) || i,
                                c = B.useContext(u);
                            if (c) return c;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, aA.apply(void 0, [r].concat(ec(t)))]
                }(ok), 2),
                oA = oD[0];
            oD[1];
            var oR = Z(oA(ok), 2),
                oM = oR[0],
                o_ = oR[1],
                oO = function(e) {
                    var t, n, r, i, a, o, s, u, c, l, d, p, f, h, m, v, b, g = e.__scopeDialog,
                        y = e.children,
                        w = e.open,
                        E = e.defaultOpen,
                        P = e.onOpenChange,
                        S = e.modal,
                        x = B.useRef(null),
                        T = B.useRef(null),
                        C = Z((c = (u = {
                            prop: w,
                            defaultProp: E,
                            onChange: P
                        }).prop, f = (p = Z((n = (t = {
                            defaultProp: u.defaultProp,
                            onChange: d = void 0 === (l = u.onChange) ? function() {} : l
                        }).defaultProp, r = t.onChange, a = Z(i = B.useState(n), 1)[0], o = B.useRef(a), s = aL(r), B.useEffect(function() {
                            o.current !== a && (s(a), o.current = a)
                        }, [a, o, s]), i), 2))[0], h = p[1], v = (m = void 0 !== c) ? c : f, b = aL(d), [v, B.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(c) : e;
                                t !== c && b(t)
                            } else h(e)
                        }, [m, c, h, b])]), 2),
                        N = C[0],
                        I = C[1];
                    return (0, U.jsx)(oM, {
                        scope: g,
                        triggerRef: x,
                        contentRef: T,
                        contentId: aO(),
                        titleId: aO(),
                        descriptionId: aO(),
                        open: void 0 !== N && N,
                        onOpenChange: I,
                        onOpenToggle: B.useCallback(function() {
                            return I(function(e) {
                                return !e
                            })
                        }, [I]),
                        modal: void 0 === S || S,
                        children: y
                    })
                };
            oO.displayName = ok;
            var oL = "DialogTrigger";
            B.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = eC(e, ["__scopeDialog"]),
                    i = o_(oL, n),
                    a = ac(t, i.triggerRef);
                return (0, U.jsx)(aV.button, J(Y({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": o2(i.open)
                }, r), {
                    ref: a,
                    onClick: aD(e.onClick, i.onOpenToggle)
                }))
            }).displayName = oL;
            var oj = "DialogPortal",
                oU = Z(oA(oj, {
                    forceMount: void 0
                }), 2),
                oB = oU[0],
                oH = oU[1],
                oF = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        a = o_(oj, t);
                    return (0, U.jsx)(oB, {
                        scope: t,
                        forceMount: n,
                        children: B.Children.map(r, function(e) {
                            return (0, U.jsx)(aq, {
                                present: n || a.open,
                                children: (0, U.jsx)(aG, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            oF.displayName = oj;
            var oV = "DialogOverlay",
                oG = B.forwardRef(function(e, t) {
                    var n = oH(oV, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        a = eC(e, ["forceMount"]),
                        o = o_(oV, e.__scopeDialog);
                    return o.modal ? (0, U.jsx)(aq, {
                        present: i || o.open,
                        children: (0, U.jsx)(oz, J(Y({}, a), {
                            ref: t
                        }))
                    }) : null
                });
            oG.displayName = oV;
            var oq = aB("DialogOverlay.RemoveScroll"),
                oz = B.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = eC(e, ["__scopeDialog"]),
                        i = o_(oV, n);
                    return (0, U.jsx)(oE, {
                        as: oq,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, U.jsx)(aV.div, J(Y({
                            "data-state": o2(i.open)
                        }, r), {
                            ref: t,
                            style: Y({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                oY = "DialogContent",
                oK = B.forwardRef(function(e, t) {
                    var n = oH(oY, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        a = eC(e, ["forceMount"]),
                        o = o_(oY, e.__scopeDialog);
                    return (0, U.jsx)(aq, {
                        present: i || o.open,
                        children: o.modal ? (0, U.jsx)(oW, J(Y({}, a), {
                            ref: t
                        })) : (0, U.jsx)(oX, J(Y({}, a), {
                            ref: t
                        }))
                    })
                });
            oK.displayName = oY;
            var oW = B.forwardRef(function(e, t) {
                    var n = o_(oY, e.__scopeDialog),
                        r = B.useRef(null),
                        i = ac(t, n.contentRef, r);
                    return B.useEffect(function() {
                        var e = r.current;
                        if (e) return oI(e)
                    }, []), (0, U.jsx)(oQ, J(Y({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: aD(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: aD(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: aD(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                oX = B.forwardRef(function(e, t) {
                    var n = o_(oY, e.__scopeDialog),
                        r = B.useRef(!1),
                        i = B.useRef(!1);
                    return (0, U.jsx)(oQ, J(Y({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var a, o;
                            null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var a, o, s = t.target;
                            (null == (o = n.triggerRef.current) ? void 0 : o.contains(s)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                oQ = B.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        a = e.onCloseAutoFocus,
                        o = eC(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        s = o_(oY, n),
                        u = B.useRef(null),
                        c = ac(t, u);
                    return (0, aY.useFocusGuards)(), (0, U.jsxs)(U.Fragment, {
                        children: [(0, U.jsx)(aU.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: a,
                            children: (0, U.jsx)(aj.DismissableLayer, J(Y({
                                role: "dialog",
                                id: s.contentId,
                                "aria-describedby": s.descriptionId,
                                "aria-labelledby": s.titleId,
                                "data-state": o2(s.open)
                            }, o), {
                                ref: c,
                                onDismiss: function() {
                                    return s.onOpenChange(!1)
                                }
                            }))
                        }), (0, U.jsxs)(U.Fragment, {
                            children: [(0, U.jsx)(o6, {
                                titleId: s.titleId
                            }), (0, U.jsx)(o7, {
                                contentRef: u,
                                descriptionId: s.descriptionId
                            })]
                        })]
                    })
                }),
                oZ = "DialogTitle",
                oJ = B.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = eC(e, ["__scopeDialog"]),
                        i = o_(oZ, n);
                    return (0, U.jsx)(aV.h2, J(Y({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            oJ.displayName = oZ;
            var o$ = "DialogDescription";
            B.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = eC(e, ["__scopeDialog"]),
                    i = o_(o$, n);
                return (0, U.jsx)(aV.p, J(Y({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = o$;
            var o0 = "DialogClose",
                o1 = B.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = eC(e, ["__scopeDialog"]),
                        i = o_(o0, n);
                    return (0, U.jsx)(aV.button, J(Y({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: aD(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function o2(e) {
                return e ? "open" : "closed"
            }
            o1.displayName = o0;
            var o4 = "DialogTitleWarning",
                o3 = Z((w = {
                    contentName: oY,
                    titleName: oZ,
                    docsSlug: "dialog"
                }, E = B.createContext(w), (P = function(e) {
                    var t = e.children,
                        n = eC(e, ["children"]),
                        r = B.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, U.jsx)(E.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = o4 + "Provider", [P, function(e) {
                    var t = B.useContext(E);
                    if (t) return t;
                    if (void 0 !== w) return w;
                    throw Error("`".concat(e, "` must be used within `").concat(o4, "`"))
                }]), 2),
                o5 = (o3[0], o3[1]),
                o6 = function(e) {
                    var t = e.titleId,
                        n = o5(o4),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return B.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                o7 = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = o5("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return B.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                o8 = Symbol("radix.slottable");

            function o9(e) {
                return B.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === o8
            }
            var se = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, a, o, s = (n = i = "Primitive.".concat(t), (r = B.forwardRef(function(e, t) {
                            var n = e.children,
                                r = eC(e, ["children"]);
                            if (B.isValidElement(n)) {
                                var i, a, o, s, u, c = (u = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (u = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    l = function(e, t) {
                                        var n = Y({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                a = t[r];
                                            /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = a.apply(void 0, ec(t));
                                                return i.apply(void 0, ec(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = Y({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                        }(r);
                                        return Y({}, e, n)
                                    }(r, n.props);
                                return n.type !== B.Fragment && (l.ref = t ? au(t, c) : c), B.cloneElement(n, l)
                            }
                            return B.Children.count(n) > 1 ? B.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), a = r, (o = B.forwardRef(function(e, t) {
                            var n = e.children,
                                r = eC(e, ["children"]),
                                i = B.Children.toArray(n),
                                o = i.find(o9);
                            if (o) {
                                var s = o.props.children,
                                    u = i.map(function(e) {
                                        return e !== o ? e : B.Children.count(s) > 1 ? B.Children.only(null) : B.isValidElement(s) ? s.props.children : null
                                    });
                                return (0, U.jsx)(a, J(Y({}, r), {
                                    ref: t,
                                    children: B.isValidElement(s) ? B.cloneElement(s, void 0, u) : null
                                }))
                            }
                            return (0, U.jsx)(a, J(Y({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), o),
                        u = B.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = eC(e, ["asChild"]),
                                a = r ? s : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, U.jsx)(a, J(Y({}, i), {
                                ref: n
                            }))
                        });
                    return u.displayName = "Primitive.".concat(t), J(Y({}, e), z({}, t, u))
                }, {}),
                st = Object.freeze({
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
                sn = B.forwardRef(function(e, t) {
                    return (0, U.jsx)(se.span, J(Y({}, e), {
                        ref: t,
                        style: Y({}, st, e.style)
                    }))
                });
            sn.displayName = "VisuallyHidden";
            var sr = (0, B.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                si = function() {
                    var e = (0, B.useContext)(sr);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                sa = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                so = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                ss = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                su = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        a = e.type,
                        o = void 0 === a ? "Default" : a,
                        s = e.isModal,
                        u = e.hasCloseAffordance,
                        c = e.closeLabel,
                        l = e.hasMarginTop,
                        d = void 0 === l || l,
                        p = e.hasMarginBottom,
                        f = void 0 === p || p,
                        h = e.hasDescription,
                        m = void 0 !== h && h,
                        v = e.experimentalDisablePointerEventsStylingOnBody,
                        b = void 0 !== v && v,
                        g = (0, B.useMemo)(function() {
                            return {
                                size: i,
                                isModal: s,
                                type: o,
                                hasCloseAffordance: u,
                                closeLabel: c,
                                hasMarginTop: d,
                                hasMarginBottom: f,
                                hasDescription: m
                            }
                        }, [i, s, o, u, c, d, f, m]);
                    return (0, B.useEffect)(function() {
                        b && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [b, t]), H().createElement(sr.Provider, {
                        value: g
                    }, H().createElement(oO, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            su.displayName = "Dialog";
            var sc = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    a = e.overlayStyle,
                    o = e.onOpenAutoFocus,
                    s = eC(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    u = si(),
                    c = u.size,
                    l = u.isModal,
                    d = u.hasCloseAffordance,
                    p = u.closeLabel,
                    f = u.hasDescription,
                    h = id("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", l && "bg-common-backdrop", i),
                    m = id("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return H().createElement(oF, null, H().createElement(oG, {
                    className: h,
                    style: a
                }, H().createElement(oK, Y({
                    className: m,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: o
                }, !f && {
                    "aria-describedby": void 0
                }, s), d && H().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, H().createElement(o1, {
                    asChild: !0
                }, H().createElement(ak, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": p
                }))), t)))
            };
            sc.displayName = "DialogContent";
            var sl = function(e) {
                var t = e.children,
                    n = e.className,
                    r = eC(e, ["children", "className"]),
                    i = si(),
                    a = i.size,
                    o = i.hasMarginTop,
                    s = i.hasMarginBottom,
                    u = id(sa[a], o && so[a], s && ss[a], n);
                return H().createElement("div", Y({
                    className: u
                }, r), t)
            };
            sl.displayName = "DialogBody";
            var sd = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = eC(e, ["children", "className", "hidden"]),
                    a = H().createElement(oJ, Y({
                        className: n
                    }, i), t);
                return r ? H().createElement(sn, null, a) : a
            };
            sd.displayName = "DialogTitle";
            var sp = function(e) {
                var t = e.children,
                    n = e.className,
                    r = eC(e, ["children", "className"]),
                    i = si().size,
                    a = id(sa[i], ss[i], n);
                return H().createElement("div", Y({
                    className: a
                }, r), t)
            };
            sp.displayName = "DialogFooter";
            var sf = "__FN_nvfToKPAOuiV__",
                sh = "__FN_END_nvfToKPAOuiV__",
                sm = new RegExp("".concat(sf, "(\\d+)\\|")),
                sv = new RegExp("".concat(sh, "(\\d+)\\|")),
                sb = function(e, t, n) {
                    var r = Y({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            a = "".concat(sf).concat(n, "|"),
                            o = "".concat(sh).concat(n, "|");
                        r[e.opening] = a, r[e.closing] = o, i[n] = {
                            start: a,
                            end: o,
                            render: e.render
                        }
                    });
                    var a = function(e) {
                            var t = [],
                                n = sm.exec(e),
                                r = sv.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var o = null == n[1] ? void 0 : i[n[1]];
                            if (null == o) return null;
                            var s = e.indexOf(o.end);
                            if (s < n.index + n[0].length) return null;
                            var u = a(e.slice(n.index + n[0].length, s));
                            if (null == u) return null;
                            t.push(o.render(u));
                            var c = e.slice(s + o.end.length);
                            if (c.length > 0) {
                                var l = a(c);
                                if (null == l) return null;
                                t.push.apply(t, ec(l))
                            }
                            return t
                        },
                        o = a(e(r));
                    return null == o ? null : o.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, U.jsx)(B.Fragment, {
                            children: e
                        }, t)
                    })
                };

            function sg(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }
            var sy = "WwwCommon",
                sw = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = er(i, Error) ? i.name || "Error" : "UnknownError",
                                o = r ? "".concat(r, "_").concat(e) : e;
                            return sg("captureException", function() {
                                null == n || n(i, {
                                    error_counter: o
                                })
                            }), J(Y({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = Z(n, 2),
                                a = i[0],
                                o = i[1];
                            sg("publish", function() {
                                t(a, o)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = Z(n, 3),
                                o = a[0],
                                s = a[1],
                                u = a[2],
                                c = i(o, J(Y({}, null != s ? s : {}), {
                                    severity: "error"
                                }), u);
                            sg("publish", function() {
                                t(o, c)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = Z(n, 3),
                                o = a[0],
                                s = a[1],
                                u = a[2],
                                c = i(o, J(Y({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), u);
                            sg("publish", function() {
                                t(o, c)
                            })
                        }
                    }
                }({
                    publish: r3(sy)
                });
            sw.trackCounter;
            var sE = sw.trackError;
            sw.trackCriticalError;
            var sP = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                sS = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                sx = function(e, t, n) {
                    var r;
                    "u" > typeof window && sE(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = sP()) ? r : "unknown"
                    })
                },
                sT = function(e) {
                    var t, n, r, i, a, o, s, u, c, l, d, p, f, h = (t = tT(e), n = {
                        "!": ta().messages
                    }, r = t ? "!.".concat(t) : "!", a = (i = ta()).cache, o = i.formats, s = i.formatters, u = i.getMessageFallback, c = i.locale, l = i.onError, d = i.timeZone, p = n["!"], f = "!" === r ? void 0 : r.slice(2), d || to || !ts || (to = !0, l(new ew(eE.ENVIRONMENT_FALLBACK, void 0))), (0, B.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? tt(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new ew(eE.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: a,
                                formatters: s,
                                getMessageFallback: u,
                                messages: p,
                                namespace: f,
                                onError: l,
                                formats: o,
                                locale: c,
                                timeZone: d
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    a = void 0 === i ? e9 : i,
                                    o = e.locale,
                                    s = e.messagesOrError,
                                    u = e.namespace,
                                    c = e.onError,
                                    l = e.timeZone,
                                    d = er(s, ew);

                                function p(e, t, n, r) {
                                    var i = new ew(t, n);
                                    return c(i), null != r ? r : a({
                                        error: i,
                                        key: e,
                                        namespace: u
                                    })
                                }

                                function f(e, i, f, h) {
                                    var m, v, b;
                                    if (d) {
                                        if (!h) return c(s), a({
                                            error: s,
                                            key: e,
                                            namespace: u
                                        });
                                        m = h
                                    } else try {
                                        m = tt(o, s, e, u)
                                    } catch (t) {
                                        if (!h) return p(e, eE.MISSING_MESSAGE, t.message, h);
                                        m = h
                                    }
                                    try {
                                        var g, y = e8(u, e);
                                        return e7(y, m, i ? (g = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, B.isValidElement)(i) ? (0, B.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, g[e] = t
                                        }), g) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: f,
                                            locale: o,
                                            timeZone: l
                                        })
                                    } catch (t) {
                                        return er(t, ew) ? (v = t.code, b = t.originalMessage) : (v = eE.FORMATTING_ERROR, b = t.message), p(e, v, b, h)
                                    }
                                }

                                function h(e, t, n, r) {
                                    var i = f(e, t, n, r);
                                    return "string" != typeof i ? p(e, eE.INVALID_MESSAGE, void 0) : i
                                }
                                return h.rich = f, h.markup = function(e, t, n, r) {
                                    return f(e, t, n, r)
                                }, h.raw = function(e) {
                                    if (d) return c(s), a({
                                        error: s,
                                        key: e,
                                        namespace: u
                                    });
                                    try {
                                        return tt(o, s, e, u)
                                    } catch (t) {
                                        return p(e, eE.MISSING_MESSAGE, t.message)
                                    }
                                }, h.has = function(e) {
                                    if (d) return !1;
                                    try {
                                        return tt(o, s, e, u), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, h
                            }(J(Y({}, e), {
                                messagesOrError: t
                            }))
                    }, [a, s, u, p, f, l, o, c, d]));
                    return (0, B.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = tT(t);
                            return void 0 === r || h.has(i) ? h(i, n) : (sx("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return h.rich(tT(e), t)
                            },
                            has: function(e) {
                                return sS(e) && h.has(tT(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!sS(t)) return sx("TranslationKeyNotFound", e, String(t)), r;
                                var i = tT(t),
                                    a = h.has(i);
                                return a || sx("TranslationKeyNotFound", e, i), a ? h(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!sS(t)) return sx("TranslationKeyNotFound", e, String(t)), null;
                                var i = tT(t);
                                if (!h.has(i)) return sx("TranslationKeyNotFound", e, i), null;
                                var a = sb(function(e) {
                                    return h(i, e)
                                }, n, r);
                                return null == a && sx("TranslationMalformed", e, i), a
                            }
                        })
                    }, [h, e])
                };

            function sC(e) {
                return (sC = "function" == typeof Symbol && "symbol" == typeof Symbol.iterator ? function(e) {
                    return typeof e
                } : function(e) {
                    return e && "function" == typeof Symbol && e.constructor === Symbol && e !== Symbol.prototype ? "symbol" : typeof e
                })(e)
            }

            function sN(e, t) {
                if (t.length < e) throw TypeError(e + " argument" + (e > 1 ? "s" : "") + " required, but only " + t.length + " present")
            }

            function sI(e) {
                sN(1, arguments);
                var t = Object.prototype.toString.call(e);
                return er(e, Date) || "object" === sC(e) && "[object Date]" === t ? new Date(e.getTime()) : "number" == typeof e || "[object Number]" === t ? new Date(e) : (("string" == typeof e || "[object String]" === t) && "u" > typeof console && (console.warn("Starting with v2.0.0-beta.1 date-fns doesn't accept strings as date arguments. Please use `parseISO` to parse strings. See: https://github.com/date-fns/date-fns/blob/master/docs/upgradeGuide.md#string-arguments"), console.warn(Error().stack)), new Date(NaN))
            }

            function sk(e) {
                if (null === e || !0 === e || !1 === e) return NaN;
                var t = Number(e);
                return isNaN(t) ? t : t < 0 ? Math.ceil(t) : Math.floor(t)
            }

            function sD(e, t) {
                return sN(2, arguments),
                    function(e, t) {
                        return sN(2, arguments), new Date(sI(e).getTime() + sk(t))
                    }(e, -sk(t))
            }

            function sA(e) {
                sN(1, arguments);
                var t = sI(e),
                    n = t.getUTCDay();
                return t.setUTCDate(t.getUTCDate() - (7 * (n < 1) + n - 1)), t.setUTCHours(0, 0, 0, 0), t
            }

            function sR(e) {
                sN(1, arguments);
                var t = sI(e),
                    n = t.getUTCFullYear(),
                    r = new Date(0);
                r.setUTCFullYear(n + 1, 0, 4), r.setUTCHours(0, 0, 0, 0);
                var i = sA(r),
                    a = new Date(0);
                a.setUTCFullYear(n, 0, 4), a.setUTCHours(0, 0, 0, 0);
                var o = sA(a);
                return t.getTime() >= i.getTime() ? n + 1 : t.getTime() >= o.getTime() ? n : n - 1
            }

            function sM(e) {
                sN(1, arguments);
                var t = sI(e);
                return Math.round((sA(t).getTime() - (function(e) {
                    sN(1, arguments);
                    var t = sR(e),
                        n = new Date(0);
                    return n.setUTCFullYear(t, 0, 4), n.setUTCHours(0, 0, 0, 0), sA(n)
                })(t).getTime()) / 6048e5) + 1
            }
            var s_ = {};

            function sO(e, t) {
                sN(1, arguments);
                var n, r, i, a, o, s, u, c, l = sk(null != (n = null != (r = null != (i = null != (a = null == t ? void 0 : t.weekStartsOn) ? a : null == t || null == (o = t.locale) || null == (s = o.options) ? void 0 : s.weekStartsOn) ? i : s_.weekStartsOn) ? r : null == (u = s_.locale) || null == (c = u.options) ? void 0 : c.weekStartsOn) ? n : 0);
                if (!(l >= 0 && l <= 6)) throw RangeError("weekStartsOn must be between 0 and 6 inclusively");
                var d = sI(e),
                    p = d.getUTCDay();
                return d.setUTCDate(d.getUTCDate() - (7 * (p < l) + p - l)), d.setUTCHours(0, 0, 0, 0), d
            }

            function sL(e, t) {
                sN(1, arguments);
                var n, r, i, a, o, s, u, c, l = sI(e),
                    d = l.getUTCFullYear(),
                    p = sk(null != (n = null != (r = null != (i = null != (a = null == t ? void 0 : t.firstWeekContainsDate) ? a : null == t || null == (o = t.locale) || null == (s = o.options) ? void 0 : s.firstWeekContainsDate) ? i : s_.firstWeekContainsDate) ? r : null == (u = s_.locale) || null == (c = u.options) ? void 0 : c.firstWeekContainsDate) ? n : 1);
                if (!(p >= 1 && p <= 7)) throw RangeError("firstWeekContainsDate must be between 1 and 7 inclusively");
                var f = new Date(0);
                f.setUTCFullYear(d + 1, 0, p), f.setUTCHours(0, 0, 0, 0);
                var h = sO(f, t),
                    m = new Date(0);
                m.setUTCFullYear(d, 0, p), m.setUTCHours(0, 0, 0, 0);
                var v = sO(m, t);
                return l.getTime() >= h.getTime() ? d + 1 : l.getTime() >= v.getTime() ? d : d - 1
            }

            function sj(e, t) {
                sN(1, arguments);
                var n = sI(e);
                return Math.round((sO(n, t).getTime() - (function(e, t) {
                    sN(1, arguments);
                    var n, r, i, a, o, s, u, c, l = sk(null != (n = null != (r = null != (i = null != (a = null == t ? void 0 : t.firstWeekContainsDate) ? a : null == t || null == (o = t.locale) || null == (s = o.options) ? void 0 : s.firstWeekContainsDate) ? i : s_.firstWeekContainsDate) ? r : null == (u = s_.locale) || null == (c = u.options) ? void 0 : c.firstWeekContainsDate) ? n : 1),
                        d = sL(e, t),
                        p = new Date(0);
                    return p.setUTCFullYear(d, 0, l), p.setUTCHours(0, 0, 0, 0), sO(p, t)
                })(n, t).getTime()) / 6048e5) + 1
            }

            function sU(e, t) {
                for (var n = Math.abs(e).toString(); n.length < t;) n = "0" + n;
                return (e < 0 ? "-" : "") + n
            }
            var sB = function(e, t) {
                    var n = e.getUTCFullYear(),
                        r = n > 0 ? n : 1 - n;
                    return sU("yy" === t ? r % 100 : r, t.length)
                },
                sH = function(e, t) {
                    var n = e.getUTCMonth();
                    return "M" === t ? String(n + 1) : sU(n + 1, 2)
                },
                sF = function(e, t) {
                    var n = t.length;
                    return sU(Math.floor(e.getUTCMilliseconds() * Math.pow(10, n - 3)), t.length)
                };

            function sV(e, t) {
                var n = e > 0 ? "-" : "+",
                    r = Math.abs(e),
                    i = Math.floor(r / 60),
                    a = r % 60;
                return 0 === a ? n + String(i) : n + String(i) + (t || "") + sU(a, 2)
            }

            function sG(e, t) {
                return e % 60 == 0 ? (e > 0 ? "-" : "+") + sU(Math.abs(e) / 60, 2) : sq(e, t)
            }

            function sq(e, t) {
                var n = Math.abs(e);
                return (e > 0 ? "-" : "+") + sU(Math.floor(n / 60), 2) + (t || "") + sU(n % 60, 2)
            }
            var sz = {
                    G: function(e, t, n) {
                        var r = +(e.getUTCFullYear() > 0);
                        switch (t) {
                            case "G":
                            case "GG":
                            case "GGG":
                                return n.era(r, {
                                    width: "abbreviated"
                                });
                            case "GGGGG":
                                return n.era(r, {
                                    width: "narrow"
                                });
                            default:
                                return n.era(r, {
                                    width: "wide"
                                })
                        }
                    },
                    y: function(e, t, n) {
                        if ("yo" === t) {
                            var r = e.getUTCFullYear();
                            return n.ordinalNumber(r > 0 ? r : 1 - r, {
                                unit: "year"
                            })
                        }
                        return sB(e, t)
                    },
                    Y: function(e, t, n, r) {
                        var i = sL(e, r),
                            a = i > 0 ? i : 1 - i;
                        return "YY" === t ? sU(a % 100, 2) : "Yo" === t ? n.ordinalNumber(a, {
                            unit: "year"
                        }) : sU(a, t.length)
                    },
                    R: function(e, t) {
                        return sU(sR(e), t.length)
                    },
                    u: function(e, t) {
                        return sU(e.getUTCFullYear(), t.length)
                    },
                    Q: function(e, t, n) {
                        var r = Math.ceil((e.getUTCMonth() + 1) / 3);
                        switch (t) {
                            case "Q":
                                return String(r);
                            case "QQ":
                                return sU(r, 2);
                            case "Qo":
                                return n.ordinalNumber(r, {
                                    unit: "quarter"
                                });
                            case "QQQ":
                                return n.quarter(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "QQQQQ":
                                return n.quarter(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            default:
                                return n.quarter(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    q: function(e, t, n) {
                        var r = Math.ceil((e.getUTCMonth() + 1) / 3);
                        switch (t) {
                            case "q":
                                return String(r);
                            case "qq":
                                return sU(r, 2);
                            case "qo":
                                return n.ordinalNumber(r, {
                                    unit: "quarter"
                                });
                            case "qqq":
                                return n.quarter(r, {
                                    width: "abbreviated",
                                    context: "standalone"
                                });
                            case "qqqqq":
                                return n.quarter(r, {
                                    width: "narrow",
                                    context: "standalone"
                                });
                            default:
                                return n.quarter(r, {
                                    width: "wide",
                                    context: "standalone"
                                })
                        }
                    },
                    M: function(e, t, n) {
                        var r = e.getUTCMonth();
                        switch (t) {
                            case "M":
                            case "MM":
                                return sH(e, t);
                            case "Mo":
                                return n.ordinalNumber(r + 1, {
                                    unit: "month"
                                });
                            case "MMM":
                                return n.month(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "MMMMM":
                                return n.month(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            default:
                                return n.month(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    L: function(e, t, n) {
                        var r = e.getUTCMonth();
                        switch (t) {
                            case "L":
                                return String(r + 1);
                            case "LL":
                                return sU(r + 1, 2);
                            case "Lo":
                                return n.ordinalNumber(r + 1, {
                                    unit: "month"
                                });
                            case "LLL":
                                return n.month(r, {
                                    width: "abbreviated",
                                    context: "standalone"
                                });
                            case "LLLLL":
                                return n.month(r, {
                                    width: "narrow",
                                    context: "standalone"
                                });
                            default:
                                return n.month(r, {
                                    width: "wide",
                                    context: "standalone"
                                })
                        }
                    },
                    w: function(e, t, n, r) {
                        var i = sj(e, r);
                        return "wo" === t ? n.ordinalNumber(i, {
                            unit: "week"
                        }) : sU(i, t.length)
                    },
                    I: function(e, t, n) {
                        var r = sM(e);
                        return "Io" === t ? n.ordinalNumber(r, {
                            unit: "week"
                        }) : sU(r, t.length)
                    },
                    d: function(e, t, n) {
                        var r, i;
                        return "do" === t ? n.ordinalNumber(e.getUTCDate(), {
                            unit: "date"
                        }) : (r = e, i = t, sU(r.getUTCDate(), i.length))
                    },
                    D: function(e, t, n) {
                        var r = function(e) {
                            sN(1, arguments);
                            var t = sI(e),
                                n = t.getTime();
                            return t.setUTCMonth(0, 1), t.setUTCHours(0, 0, 0, 0), Math.floor((n - t.getTime()) / 864e5) + 1
                        }(e);
                        return "Do" === t ? n.ordinalNumber(r, {
                            unit: "dayOfYear"
                        }) : sU(r, t.length)
                    },
                    E: function(e, t, n) {
                        var r = e.getUTCDay();
                        switch (t) {
                            case "E":
                            case "EE":
                            case "EEE":
                                return n.day(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "EEEEE":
                                return n.day(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            case "EEEEEE":
                                return n.day(r, {
                                    width: "short",
                                    context: "formatting"
                                });
                            default:
                                return n.day(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    e: function(e, t, n, r) {
                        var i = e.getUTCDay(),
                            a = (i - r.weekStartsOn + 8) % 7 || 7;
                        switch (t) {
                            case "e":
                                return String(a);
                            case "ee":
                                return sU(a, 2);
                            case "eo":
                                return n.ordinalNumber(a, {
                                    unit: "day"
                                });
                            case "eee":
                                return n.day(i, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "eeeee":
                                return n.day(i, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            case "eeeeee":
                                return n.day(i, {
                                    width: "short",
                                    context: "formatting"
                                });
                            default:
                                return n.day(i, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    c: function(e, t, n, r) {
                        var i = e.getUTCDay(),
                            a = (i - r.weekStartsOn + 8) % 7 || 7;
                        switch (t) {
                            case "c":
                                return String(a);
                            case "cc":
                                return sU(a, t.length);
                            case "co":
                                return n.ordinalNumber(a, {
                                    unit: "day"
                                });
                            case "ccc":
                                return n.day(i, {
                                    width: "abbreviated",
                                    context: "standalone"
                                });
                            case "ccccc":
                                return n.day(i, {
                                    width: "narrow",
                                    context: "standalone"
                                });
                            case "cccccc":
                                return n.day(i, {
                                    width: "short",
                                    context: "standalone"
                                });
                            default:
                                return n.day(i, {
                                    width: "wide",
                                    context: "standalone"
                                })
                        }
                    },
                    i: function(e, t, n) {
                        var r = e.getUTCDay(),
                            i = 0 === r ? 7 : r;
                        switch (t) {
                            case "i":
                                return String(i);
                            case "ii":
                                return sU(i, t.length);
                            case "io":
                                return n.ordinalNumber(i, {
                                    unit: "day"
                                });
                            case "iii":
                                return n.day(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "iiiii":
                                return n.day(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            case "iiiiii":
                                return n.day(r, {
                                    width: "short",
                                    context: "formatting"
                                });
                            default:
                                return n.day(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    a: function(e, t, n) {
                        var r = e.getUTCHours() / 12 >= 1 ? "pm" : "am";
                        switch (t) {
                            case "a":
                            case "aa":
                                return n.dayPeriod(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "aaa":
                                return n.dayPeriod(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                }).toLowerCase();
                            case "aaaaa":
                                return n.dayPeriod(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            default:
                                return n.dayPeriod(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    b: function(e, t, n) {
                        var r, i = e.getUTCHours();
                        switch (r = 12 === i ? "noon" : 0 === i ? "midnight" : i / 12 >= 1 ? "pm" : "am", t) {
                            case "b":
                            case "bb":
                                return n.dayPeriod(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "bbb":
                                return n.dayPeriod(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                }).toLowerCase();
                            case "bbbbb":
                                return n.dayPeriod(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            default:
                                return n.dayPeriod(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    B: function(e, t, n) {
                        var r, i = e.getUTCHours();
                        switch (r = i >= 17 ? "evening" : i >= 12 ? "afternoon" : i >= 4 ? "morning" : "night", t) {
                            case "B":
                            case "BB":
                            case "BBB":
                                return n.dayPeriod(r, {
                                    width: "abbreviated",
                                    context: "formatting"
                                });
                            case "BBBBB":
                                return n.dayPeriod(r, {
                                    width: "narrow",
                                    context: "formatting"
                                });
                            default:
                                return n.dayPeriod(r, {
                                    width: "wide",
                                    context: "formatting"
                                })
                        }
                    },
                    h: function(e, t, n) {
                        if ("ho" === t) {
                            var r, i, a = e.getUTCHours() % 12;
                            return 0 === a && (a = 12), n.ordinalNumber(a, {
                                unit: "hour"
                            })
                        }
                        return r = e, i = t, sU(r.getUTCHours() % 12 || 12, i.length)
                    },
                    H: function(e, t, n) {
                        var r, i;
                        return "Ho" === t ? n.ordinalNumber(e.getUTCHours(), {
                            unit: "hour"
                        }) : (r = e, i = t, sU(r.getUTCHours(), i.length))
                    },
                    K: function(e, t, n) {
                        var r = e.getUTCHours() % 12;
                        return "Ko" === t ? n.ordinalNumber(r, {
                            unit: "hour"
                        }) : sU(r, t.length)
                    },
                    k: function(e, t, n) {
                        var r = e.getUTCHours();
                        return (0 === r && (r = 24), "ko" === t) ? n.ordinalNumber(r, {
                            unit: "hour"
                        }) : sU(r, t.length)
                    },
                    m: function(e, t, n) {
                        var r, i;
                        return "mo" === t ? n.ordinalNumber(e.getUTCMinutes(), {
                            unit: "minute"
                        }) : (r = e, i = t, sU(r.getUTCMinutes(), i.length))
                    },
                    s: function(e, t, n) {
                        var r, i;
                        return "so" === t ? n.ordinalNumber(e.getUTCSeconds(), {
                            unit: "second"
                        }) : (r = e, i = t, sU(r.getUTCSeconds(), i.length))
                    },
                    S: function(e, t) {
                        return sF(e, t)
                    },
                    X: function(e, t, n, r) {
                        var i = (r._originalDate || e).getTimezoneOffset();
                        if (0 === i) return "Z";
                        switch (t) {
                            case "X":
                                return sG(i);
                            case "XXXX":
                            case "XX":
                                return sq(i);
                            default:
                                return sq(i, ":")
                        }
                    },
                    x: function(e, t, n, r) {
                        var i = (r._originalDate || e).getTimezoneOffset();
                        switch (t) {
                            case "x":
                                return sG(i);
                            case "xxxx":
                            case "xx":
                                return sq(i);
                            default:
                                return sq(i, ":")
                        }
                    },
                    O: function(e, t, n, r) {
                        var i = (r._originalDate || e).getTimezoneOffset();
                        switch (t) {
                            case "O":
                            case "OO":
                            case "OOO":
                                return "GMT" + sV(i, ":");
                            default:
                                return "GMT" + sq(i, ":")
                        }
                    },
                    z: function(e, t, n, r) {
                        var i = (r._originalDate || e).getTimezoneOffset();
                        switch (t) {
                            case "z":
                            case "zz":
                            case "zzz":
                                return "GMT" + sV(i, ":");
                            default:
                                return "GMT" + sq(i, ":")
                        }
                    },
                    t: function(e, t, n, r) {
                        return sU(Math.floor((r._originalDate || e).getTime() / 1e3), t.length)
                    },
                    T: function(e, t, n, r) {
                        return sU((r._originalDate || e).getTime(), t.length)
                    }
                },
                sY = function(e, t) {
                    switch (e) {
                        case "P":
                            return t.date({
                                width: "short"
                            });
                        case "PP":
                            return t.date({
                                width: "medium"
                            });
                        case "PPP":
                            return t.date({
                                width: "long"
                            });
                        default:
                            return t.date({
                                width: "full"
                            })
                    }
                },
                sK = function(e, t) {
                    switch (e) {
                        case "p":
                            return t.time({
                                width: "short"
                            });
                        case "pp":
                            return t.time({
                                width: "medium"
                            });
                        case "ppp":
                            return t.time({
                                width: "long"
                            });
                        default:
                            return t.time({
                                width: "full"
                            })
                    }
                },
                sW = {
                    p: sK,
                    P: function(e, t) {
                        var n, r = e.match(/(P+)(p+)?/) || [],
                            i = r[1],
                            a = r[2];
                        if (!a) return sY(e, t);
                        switch (i) {
                            case "P":
                                n = t.dateTime({
                                    width: "short"
                                });
                                break;
                            case "PP":
                                n = t.dateTime({
                                    width: "medium"
                                });
                                break;
                            case "PPP":
                                n = t.dateTime({
                                    width: "long"
                                });
                                break;
                            default:
                                n = t.dateTime({
                                    width: "full"
                                })
                        }
                        return n.replace("{{date}}", sY(i, t)).replace("{{time}}", sK(a, t))
                    }
                };

            function sX(e) {
                var t = new Date(Date.UTC(e.getFullYear(), e.getMonth(), e.getDate(), e.getHours(), e.getMinutes(), e.getSeconds(), e.getMilliseconds()));
                return t.setUTCFullYear(e.getFullYear()), e.getTime() - t.getTime()
            }
            var sQ = ["D", "DD"],
                sZ = ["YY", "YYYY"];

            function sJ(e) {
                return -1 !== sQ.indexOf(e)
            }

            function s$(e) {
                return -1 !== sZ.indexOf(e)
            }

            function s0(e, t, n) {
                if ("YYYY" === e) throw RangeError("Use `yyyy` instead of `YYYY` (in `".concat(t, "`) for formatting years to the input `").concat(n, "`; see: https://github.com/date-fns/date-fns/blob/master/docs/unicodeTokens.md"));
                if ("YY" === e) throw RangeError("Use `yy` instead of `YY` (in `".concat(t, "`) for formatting years to the input `").concat(n, "`; see: https://github.com/date-fns/date-fns/blob/master/docs/unicodeTokens.md"));
                if ("D" === e) throw RangeError("Use `d` instead of `D` (in `".concat(t, "`) for formatting days of the month to the input `").concat(n, "`; see: https://github.com/date-fns/date-fns/blob/master/docs/unicodeTokens.md"));
                if ("DD" === e) throw RangeError("Use `dd` instead of `DD` (in `".concat(t, "`) for formatting days of the month to the input `").concat(n, "`; see: https://github.com/date-fns/date-fns/blob/master/docs/unicodeTokens.md"))
            }
            var s1 = {
                lessThanXSeconds: {
                    one: "less than a second",
                    other: "less than {{count}} seconds"
                },
                xSeconds: {
                    one: "1 second",
                    other: "{{count}} seconds"
                },
                halfAMinute: "half a minute",
                lessThanXMinutes: {
                    one: "less than a minute",
                    other: "less than {{count}} minutes"
                },
                xMinutes: {
                    one: "1 minute",
                    other: "{{count}} minutes"
                },
                aboutXHours: {
                    one: "about 1 hour",
                    other: "about {{count}} hours"
                },
                xHours: {
                    one: "1 hour",
                    other: "{{count}} hours"
                },
                xDays: {
                    one: "1 day",
                    other: "{{count}} days"
                },
                aboutXWeeks: {
                    one: "about 1 week",
                    other: "about {{count}} weeks"
                },
                xWeeks: {
                    one: "1 week",
                    other: "{{count}} weeks"
                },
                aboutXMonths: {
                    one: "about 1 month",
                    other: "about {{count}} months"
                },
                xMonths: {
                    one: "1 month",
                    other: "{{count}} months"
                },
                aboutXYears: {
                    one: "about 1 year",
                    other: "about {{count}} years"
                },
                xYears: {
                    one: "1 year",
                    other: "{{count}} years"
                },
                overXYears: {
                    one: "over 1 year",
                    other: "over {{count}} years"
                },
                almostXYears: {
                    one: "almost 1 year",
                    other: "almost {{count}} years"
                }
            };

            function s2(e) {
                return function() {
                    var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        n = t.width ? String(t.width) : e.defaultWidth;
                    return e.formats[n] || e.formats[e.defaultWidth]
                }
            }
            var s4 = {
                    date: s2({
                        formats: {
                            full: "EEEE, MMMM do, y",
                            long: "MMMM do, y",
                            medium: "MMM d, y",
                            short: "MM/dd/yyyy"
                        },
                        defaultWidth: "full"
                    }),
                    time: s2({
                        formats: {
                            full: "h:mm:ss a zzzz",
                            long: "h:mm:ss a z",
                            medium: "h:mm:ss a",
                            short: "h:mm a"
                        },
                        defaultWidth: "full"
                    }),
                    dateTime: s2({
                        formats: {
                            full: "{{date}} 'at' {{time}}",
                            long: "{{date}} 'at' {{time}}",
                            medium: "{{date}}, {{time}}",
                            short: "{{date}}, {{time}}"
                        },
                        defaultWidth: "full"
                    })
                },
                s3 = {
                    lastWeek: "'last' eeee 'at' p",
                    yesterday: "'yesterday at' p",
                    today: "'today at' p",
                    tomorrow: "'tomorrow at' p",
                    nextWeek: "eeee 'at' p",
                    other: "P"
                };

            function s5(e) {
                return function(t, n) {
                    var r;
                    if ("formatting" === (null != n && n.context ? String(n.context) : "standalone") && e.formattingValues) {
                        var i = e.defaultFormattingWidth || e.defaultWidth,
                            a = null != n && n.width ? String(n.width) : i;
                        r = e.formattingValues[a] || e.formattingValues[i]
                    } else {
                        var o = e.defaultWidth,
                            s = null != n && n.width ? String(n.width) : e.defaultWidth;
                        r = e.values[s] || e.values[o]
                    }
                    return r[e.argumentCallback ? e.argumentCallback(t) : t]
                }
            }

            function s6(e) {
                return function(t) {
                    var n, r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        i = r.width,
                        a = i && e.matchPatterns[i] || e.matchPatterns[e.defaultMatchWidth],
                        o = t.match(a);
                    if (!o) return null;
                    var s = o[0],
                        u = i && e.parsePatterns[i] || e.parsePatterns[e.defaultParseWidth],
                        c = Array.isArray(u) ? function(e, t) {
                            for (var n = 0; n < e.length; n++)
                                if (t(e[n])) return n
                        }(u, function(e) {
                            return e.test(s)
                        }) : function(e, t) {
                            for (var n in e)
                                if (e.hasOwnProperty(n) && t(e[n])) return n
                        }(u, function(e) {
                            return e.test(s)
                        });
                    return n = e.valueCallback ? e.valueCallback(c) : c, {
                        value: n = r.valueCallback ? r.valueCallback(n) : n,
                        rest: t.slice(s.length)
                    }
                }
            }
            var s7 = {
                    code: "en-US",
                    formatDistance: function(e, t, n) {
                        var r, i = s1[e];
                        if (r = "string" == typeof i ? i : 1 === t ? i.one : i.other.replace("{{count}}", t.toString()), null != n && n.addSuffix)
                            if (n.comparison && n.comparison > 0) return "in " + r;
                            else return r + " ago";
                        return r
                    },
                    formatLong: s4,
                    formatRelative: function(e, t, n, r) {
                        return s3[e]
                    },
                    localize: {
                        ordinalNumber: function(e, t) {
                            var n = Number(e),
                                r = n % 100;
                            if (r > 20 || r < 10) switch (r % 10) {
                                case 1:
                                    return n + "st";
                                case 2:
                                    return n + "nd";
                                case 3:
                                    return n + "rd"
                            }
                            return n + "th"
                        },
                        era: s5({
                            values: {
                                narrow: ["B", "A"],
                                abbreviated: ["BC", "AD"],
                                wide: ["Before Christ", "Anno Domini"]
                            },
                            defaultWidth: "wide"
                        }),
                        quarter: s5({
                            values: {
                                narrow: ["1", "2", "3", "4"],
                                abbreviated: ["Q1", "Q2", "Q3", "Q4"],
                                wide: ["1st quarter", "2nd quarter", "3rd quarter", "4th quarter"]
                            },
                            defaultWidth: "wide",
                            argumentCallback: function(e) {
                                return e - 1
                            }
                        }),
                        month: s5({
                            values: {
                                narrow: ["J", "F", "M", "A", "M", "J", "J", "A", "S", "O", "N", "D"],
                                abbreviated: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"],
                                wide: ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
                            },
                            defaultWidth: "wide"
                        }),
                        day: s5({
                            values: {
                                narrow: ["S", "M", "T", "W", "T", "F", "S"],
                                short: ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"],
                                abbreviated: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"],
                                wide: ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
                            },
                            defaultWidth: "wide"
                        }),
                        dayPeriod: s5({
                            values: {
                                narrow: {
                                    am: "a",
                                    pm: "p",
                                    midnight: "mi",
                                    noon: "n",
                                    morning: "morning",
                                    afternoon: "afternoon",
                                    evening: "evening",
                                    night: "night"
                                },
                                abbreviated: {
                                    am: "AM",
                                    pm: "PM",
                                    midnight: "midnight",
                                    noon: "noon",
                                    morning: "morning",
                                    afternoon: "afternoon",
                                    evening: "evening",
                                    night: "night"
                                },
                                wide: {
                                    am: "a.m.",
                                    pm: "p.m.",
                                    midnight: "midnight",
                                    noon: "noon",
                                    morning: "morning",
                                    afternoon: "afternoon",
                                    evening: "evening",
                                    night: "night"
                                }
                            },
                            defaultWidth: "wide",
                            formattingValues: {
                                narrow: {
                                    am: "a",
                                    pm: "p",
                                    midnight: "mi",
                                    noon: "n",
                                    morning: "in the morning",
                                    afternoon: "in the afternoon",
                                    evening: "in the evening",
                                    night: "at night"
                                },
                                abbreviated: {
                                    am: "AM",
                                    pm: "PM",
                                    midnight: "midnight",
                                    noon: "noon",
                                    morning: "in the morning",
                                    afternoon: "in the afternoon",
                                    evening: "in the evening",
                                    night: "at night"
                                },
                                wide: {
                                    am: "a.m.",
                                    pm: "p.m.",
                                    midnight: "midnight",
                                    noon: "noon",
                                    morning: "in the morning",
                                    afternoon: "in the afternoon",
                                    evening: "in the evening",
                                    night: "at night"
                                }
                            },
                            defaultFormattingWidth: "wide"
                        })
                    },
                    match: {
                        ordinalNumber: (S = {
                            matchPattern: /^(\d+)(th|st|nd|rd)?/i,
                            parsePattern: /\d+/i,
                            valueCallback: function(e) {
                                return parseInt(e, 10)
                            }
                        }, function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                                n = e.match(S.matchPattern);
                            if (!n) return null;
                            var r = n[0],
                                i = e.match(S.parsePattern);
                            if (!i) return null;
                            var a = S.valueCallback ? S.valueCallback(i[0]) : i[0];
                            return {
                                value: a = t.valueCallback ? t.valueCallback(a) : a,
                                rest: e.slice(r.length)
                            }
                        }),
                        era: s6({
                            matchPatterns: {
                                narrow: /^(b|a)/i,
                                abbreviated: /^(b\.?\s?c\.?|b\.?\s?c\.?\s?e\.?|a\.?\s?d\.?|c\.?\s?e\.?)/i,
                                wide: /^(before christ|before common era|anno domini|common era)/i
                            },
                            defaultMatchWidth: "wide",
                            parsePatterns: {
                                any: [/^b/i, /^(a|c)/i]
                            },
                            defaultParseWidth: "any"
                        }),
                        quarter: s6({
                            matchPatterns: {
                                narrow: /^[1234]/i,
                                abbreviated: /^q[1234]/i,
                                wide: /^[1234](th|st|nd|rd)? quarter/i
                            },
                            defaultMatchWidth: "wide",
                            parsePatterns: {
                                any: [/1/i, /2/i, /3/i, /4/i]
                            },
                            defaultParseWidth: "any",
                            valueCallback: function(e) {
                                return e + 1
                            }
                        }),
                        month: s6({
                            matchPatterns: {
                                narrow: /^[jfmasond]/i,
                                abbreviated: /^(jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)/i,
                                wide: /^(january|february|march|april|may|june|july|august|september|october|november|december)/i
                            },
                            defaultMatchWidth: "wide",
                            parsePatterns: {
                                narrow: [/^j/i, /^f/i, /^m/i, /^a/i, /^m/i, /^j/i, /^j/i, /^a/i, /^s/i, /^o/i, /^n/i, /^d/i],
                                any: [/^ja/i, /^f/i, /^mar/i, /^ap/i, /^may/i, /^jun/i, /^jul/i, /^au/i, /^s/i, /^o/i, /^n/i, /^d/i]
                            },
                            defaultParseWidth: "any"
                        }),
                        day: s6({
                            matchPatterns: {
                                narrow: /^[smtwf]/i,
                                short: /^(su|mo|tu|we|th|fr|sa)/i,
                                abbreviated: /^(sun|mon|tue|wed|thu|fri|sat)/i,
                                wide: /^(sunday|monday|tuesday|wednesday|thursday|friday|saturday)/i
                            },
                            defaultMatchWidth: "wide",
                            parsePatterns: {
                                narrow: [/^s/i, /^m/i, /^t/i, /^w/i, /^t/i, /^f/i, /^s/i],
                                any: [/^su/i, /^m/i, /^tu/i, /^w/i, /^th/i, /^f/i, /^sa/i]
                            },
                            defaultParseWidth: "any"
                        }),
                        dayPeriod: s6({
                            matchPatterns: {
                                narrow: /^(a|p|mi|n|(in the|at) (morning|afternoon|evening|night))/i,
                                any: /^([ap]\.?\s?m\.?|midnight|noon|(in the|at) (morning|afternoon|evening|night))/i
                            },
                            defaultMatchWidth: "any",
                            parsePatterns: {
                                any: {
                                    am: /^a/i,
                                    pm: /^p/i,
                                    midnight: /^mi/i,
                                    noon: /^no/i,
                                    morning: /morning/i,
                                    afternoon: /afternoon/i,
                                    evening: /evening/i,
                                    night: /night/i
                                }
                            },
                            defaultParseWidth: "any"
                        })
                    },
                    options: {
                        weekStartsOn: 0,
                        firstWeekContainsDate: 1
                    }
                },
                s8 = /[yYQqMLwIdDecihHKkms]o|(\w)\1*|''|'(''|[^'])+('|$)|./g,
                s9 = /P+p+|P+|p+|''|'(''|[^'])+('|$)|./g,
                ue = /^'([^]*?)'?$/,
                ut = /''/g,
                un = /[a-zA-Z]/;

            function ur(e, t, n) {
                sN(2, arguments);
                var r, i, a, o, s, u, c, l, d, p, f, h, m, v, b, g, y, w, E = String(t),
                    P = null != (r = null != (i = null == n ? void 0 : n.locale) ? i : s_.locale) ? r : s7,
                    S = sk(null != (a = null != (o = null != (s = null != (u = null == n ? void 0 : n.firstWeekContainsDate) ? u : null == n || null == (c = n.locale) || null == (l = c.options) ? void 0 : l.firstWeekContainsDate) ? s : s_.firstWeekContainsDate) ? o : null == (d = s_.locale) || null == (p = d.options) ? void 0 : p.firstWeekContainsDate) ? a : 1);
                if (!(S >= 1 && S <= 7)) throw RangeError("firstWeekContainsDate must be between 1 and 7 inclusively");
                var x = sk(null != (f = null != (h = null != (m = null != (v = null == n ? void 0 : n.weekStartsOn) ? v : null == n || null == (b = n.locale) || null == (g = b.options) ? void 0 : g.weekStartsOn) ? m : s_.weekStartsOn) ? h : null == (y = s_.locale) || null == (w = y.options) ? void 0 : w.weekStartsOn) ? f : 0);
                if (!(x >= 0 && x <= 6)) throw RangeError("weekStartsOn must be between 0 and 6 inclusively");
                if (!P.localize) throw RangeError("locale must contain localize property");
                if (!P.formatLong) throw RangeError("locale must contain formatLong property");
                var T = sI(e);
                if (! function(e) {
                        return sN(1, arguments), (!! function(e) {
                            return sN(1, arguments), er(e, Date) || "object" === sC(e) && "[object Date]" === Object.prototype.toString.call(e)
                        }(e) || "number" == typeof e) && !isNaN(Number(sI(e)))
                    }(T)) throw RangeError("Invalid time value");
                var C = sX(T),
                    N = sD(T, C),
                    I = {
                        firstWeekContainsDate: S,
                        weekStartsOn: x,
                        locale: P,
                        _originalDate: T
                    };
                return E.match(s9).map(function(e) {
                    var t = e[0];
                    return "p" === t || "P" === t ? (0, sW[t])(e, P.formatLong) : e
                }).join("").match(s8).map(function(r) {
                    if ("''" === r) return "'";
                    var i, a, o = r[0];
                    if ("'" === o) {
                        return (a = (i = r).match(ue)) ? a[1].replace(ut, "'") : i
                    }
                    var s = sz[o];
                    if (s) return !(null != n && n.useAdditionalWeekYearTokens) && s$(r) && s0(r, t, String(e)), !(null != n && n.useAdditionalDayOfYearTokens) && sJ(r) && s0(r, t, String(e)), s(N, r, P.localize, I);
                    if (o.match(un)) throw RangeError("Format string contains an unescaped latin alphabet character `" + o + "`");
                    return r
                }).join("")
            }
            var ui = globalThis.window,
                ua = void 0 === ui ? void 0 : ui,
                uo = rT.EnvironmentUrls.apiGatewayUrl,
                us = new rd(new nY({
                    robloxSiteDomain: rT.EnvironmentUrls.domain,
                    basePath: "".concat(uo, "/subscriptions"),
                    credentials: "include"
                })),
                uu = function() {
                    if (ua) {
                        var e = new URLSearchParams(ua.location.search).get("referrerId");
                        if (e) {
                            var t = Number.parseInt(e, 10);
                            return Number.isFinite(t) && t > 0 ? t : void 0
                        }
                    }
                },
                uc = function(e) {
                    var t = void 0 !== e ? e : uu();
                    return null != t ? t : void 0
                },
                ul = function(e, t, n) {
                    var r = uc(n);
                    return us.subscriptionsV2GetSubscriptionProductInfo(Y({
                        subscriptionProductType: e,
                        subscriptionProductId: t
                    }, void 0 === r ? {} : {
                        referrerId: r
                    }))
                },
                ud = function(e) {
                    return ["plus-plan-changes", "products", e]
                },
                up = function() {
                    return ["plus-plan-changes", "products-refresh"]
                },
                uf = function(e) {
                    return ["plus-plan-changes", "pending", e]
                },
                uh = function(e) {
                    return ["plus-plan-changes", "product", e]
                },
                um = function() {
                    var e = (0, tR.useQueryClient)();
                    return (0, tR.useMutation)({
                        mutationFn: function(e) {
                            var t = e.subscriptionId,
                                n = e.planChangeId;
                            return us.subscriptionsV2CancelSubscriptionPlanChange({
                                subscriptionId: t,
                                cancelSubscriptionPlanChangeRequest: {
                                    planChangeId: n
                                }
                            })
                        },
                        onSuccess: function(t, n) {
                            var r = n.subscriptionId;
                            return tj(function() {
                                var t, n, i, a, o;
                                return tU(this, function(s) {
                                    switch (s.label) {
                                        case 0:
                                            return [4, e.cancelQueries({
                                                queryKey: uf(r)
                                            })];
                                        case 1:
                                            if (s.sent(), e.setQueryData(uf(r), null), i = ud(r), (a = e.getQueryData(i)) && a.length > 0) return [2];
                                            return o = e.getQueryState(i), e.setQueryDefaults(up(), {
                                                cacheTime: 1 / 0
                                            }), e.setQueryData(up(), {
                                                startingUpdateCount: (null != (t = null == o ? void 0 : o.dataUpdateCount) ? t : 0) + (null != (n = null == o ? void 0 : o.errorUpdateCount) ? n : 0)
                                            }), [2, e.invalidateQueries({
                                                queryKey: i
                                            })]
                                    }
                                })
                            })()
                        }
                    })
                },
                uv = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = e.subscriptionId,
                        n = e.enabled,
                        r = (void 0 === n || n) && !!t,
                        i = (0, tR.useQuery)({
                            queryKey: uf(null != t ? t : ""),
                            enabled: r,
                            queryFn: function() {
                                return tj(function() {
                                    var e;
                                    return tU(this, function(n) {
                                        switch (n.label) {
                                            case 0:
                                                if (!t) return [2, null];
                                                return [4, us.subscriptionsV2ListSubscriptionPlanChanges({
                                                    subscriptionId: t,
                                                    status: "Pending",
                                                    pageSize: 1
                                                })];
                                            case 1:
                                                return [2, null != (e = n.sent().planChanges.at(0)) ? e : null]
                                        }
                                    })
                                })()
                            }
                        }),
                        a = i.data,
                        o = i.isLoading;
                    return {
                        pendingPlanChange: null != a ? a : void 0,
                        isLoading: r && o
                    }
                },
                ub = function() {
                    var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        n = t.productKey,
                        r = t.enabled,
                        i = (void 0 === r || r) && void 0 !== n,
                        a = (0, tR.useQuery)({
                            queryKey: uh(null != (e = null == n ? void 0 : n.id) ? e : ""),
                            enabled: i,
                            queryFn: function() {
                                return tj(function() {
                                    return tU(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                if (!n) return [2, null];
                                                return [4, ul(n.type, n.id, null)];
                                            case 1:
                                                return [2, e.sent().subscriptionProductInfo]
                                        }
                                    })
                                })()
                            }
                        }),
                        o = a.data,
                        s = a.isLoading;
                    return {
                        targetProduct: null != o ? o : void 0,
                        isLoading: i && s
                    }
                },
                ug = function(e) {
                    var t, n, r;
                    return Math.floor((null != (t = null == (r = e.productTypeDetails.robloxSubscriptionProductDetails) || null == (n = r.featureConfig.currencySubscriptionConfig) ? void 0 : n.entitledAmountMicros) ? t : 0) / 1e6)
                },
                uy = function(e, t) {
                    var n = ug(e);
                    return n > 0 ? "".concat(t("Label.BlackbirdShort"), " ").concat(n) : t("Label.Blackbird")
                },
                uw = function(e) {
                    var t, n = e.subscriptionId,
                        r = e.nextRenewalTimestampMs,
                        i = e.className,
                        a = e.style,
                        o = e.testId,
                        s = sT("Feature.RobloxSubscription"),
                        u = tu(),
                        c = ta().locale,
                        l = uv({
                            subscriptionId: n
                        }).pendingPlanChange,
                        d = ub({
                            productKey: null == l ? void 0 : l.targetSubscriptionProductKey
                        }).targetProduct,
                        p = um(),
                        f = p.mutate,
                        h = p.isLoading,
                        m = p.isError,
                        v = p.reset,
                        b = Z((0, B.useState)(!1), 2),
                        g = b[0],
                        y = b[1],
                        w = Z((0, B.useState)(), 2),
                        E = w[0],
                        P = w[1],
                        S = null != (t = null == l ? void 0 : l.scheduledTimestampMs) ? t : r,
                        x = null == d ? void 0 : d.localizedPriceDisplayString;
                    if (!n || !l || l.planChangeId === E || !d || !x || !S) return null;
                    var T = l.planChangeId,
                        C = uy(d, s),
                        N = function() {
                            var e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                            return e && "en" === new Intl.Locale(c).language ? ur(S, "MMMM do, yyyy") : u.dateTime(S, J(Y({}, e && {
                                year: "numeric"
                            }), {
                                month: "long",
                                day: "numeric"
                            }))
                        };
                    return (0, U.jsxs)("div", {
                        className: "gap-small padding-medium bg-shift-200 radius-medium width-full flex items-start justify-between".concat(i ? " ".concat(i) : ""),
                        "data-testid": o,
                        style: a,
                        children: [(0, U.jsx)("span", {
                            className: "text-body-medium content-default",
                            children: s.html("Description.PendingPlanChangeBanner", [{
                                opening: "boldStart",
                                closing: "boldEnd",
                                render: function(e) {
                                    return (0, U.jsx)("b", {
                                        className: "content-emphasis",
                                        children: e
                                    })
                                }
                            }], {
                                productName: C,
                                date: N()
                            })
                        }), (0, U.jsx)(aC, {
                            as: "button",
                            className: "shrink-0",
                            size: "Medium",
                            underline: "always",
                            onClick: function() {
                                h || v(), y(!0)
                            },
                            children: s("Action.CancelPlanChange")
                        }), (0, U.jsx)(su, {
                            closeLabel: s("Action.Close"),
                            hasCloseAffordance: !0,
                            isModal: !0,
                            open: g,
                            size: "Small",
                            onOpenChange: y,
                            children: (0, U.jsxs)(sc, {
                                children: [(0, U.jsxs)(sl, {
                                    className: "gap-xsmall flex flex-col",
                                    children: [(0, U.jsx)(sd, {
                                        className: "text-heading-small content-emphasis",
                                        children: s("Header.PendingPlanChangeDialogTitle")
                                    }), (0, U.jsx)("p", {
                                        className: "text-body-medium content-default",
                                        children: s("Description.PendingPlanChangeDialog", {
                                            productName: C,
                                            price: x,
                                            date: N(!0)
                                        })
                                    }), (0, U.jsx)("span", {
                                        className: m ? "text-caption-medium content-system-alert" : "absolute overflow-hidden [width:0] [height:0]",
                                        role: "alert",
                                        children: m ? s("Message.CancelPlanChangeFailed") : ""
                                    })]
                                }), (0, U.jsx)(sp, {
                                    children: (0, U.jsx)(aw, {
                                        className: "width-full",
                                        isLoading: h,
                                        size: "Medium",
                                        variant: "Standard",
                                        onClick: function() {
                                            h || f({
                                                subscriptionId: n,
                                                planChangeId: T
                                            }, {
                                                onSuccess: function() {
                                                    P(T), y(!1)
                                                }
                                            })
                                        },
                                        children: s("Action.CancelPendingPlanChange")
                                    })
                                })]
                            })
                        })]
                    })
                };
            tF.urlService.getAbsoluteUrl("/upgrades/redeem?ap=0&subscriptionTargetKey="), tF.urlService.getAbsoluteUrl("/upgrades/checkout/success");
            var uE = tF.urlService.getAbsoluteUrl("/redeem"),
                uP = tF.urlService.getAbsoluteUrl("/giftcards");
            tF.urlService.getAbsoluteUrl("/my/account#!/billing");
            var uS = function(e) {
                    var t = e.width,
                        n = e.height;
                    return H().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, H().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                ux = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                uT = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                uC = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                uN = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                uI = (0, B.forwardRef)(function(e, t) {
                    var n = eI([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = r.style,
                        u = r.isDisabled,
                        c = void 0 !== u && u,
                        l = r.isLoading,
                        d = void 0 !== l && l,
                        p = r.icon,
                        f = r.size,
                        h = void 0 === f ? "Large" : f,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        b = r.asChild,
                        g = eC(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        y = Z(i, 1)[0],
                        w = id("foundation-web-button", c ? ib : [im, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", uT[h], c ? uN[v] : uC[v], o),
                        E = Y({
                            textDecoration: "none"
                        }, s),
                        P = function(e) {
                            return H().createElement(H().Fragment, null, H().createElement(iv, null), d && H().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, H().createElement(uS, {
                                width: ux[h],
                                height: ux[h]
                            })), H().createElement("span", {
                                className: id("flex items-center min-width-0", "Large" === h || "Medium" === h ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, p && H().createElement(ih, {
                                name: p,
                                size: h
                            }), H().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (b) {
                        g.as;
                        var S = eC(g, ["as"]),
                            x = H().Children.only(a);
                        return H().createElement(af, J(Y({
                            ref: y
                        }, S), {
                            className: w,
                            style: E,
                            "aria-disabled": c || void 0
                        }), H().cloneElement(x, {}, P(x.props.children)))
                    }
                    if ("a" === g.as) {
                        g.as;
                        var T = g.href,
                            C = eC(g, ["as", "href"]);
                        return H().createElement("a", J(Y({
                            ref: y
                        }, C), {
                            "aria-disabled": c,
                            href: c ? void 0 : T,
                            className: w,
                            style: E
                        }), P(a))
                    }
                    g.as;
                    var N = eC(g, ["as"]);
                    return H().createElement("button", J(Y({
                        ref: y,
                        type: "button"
                    }, N), {
                        disabled: c,
                        className: w,
                        style: E
                    }), P(a))
                }),
                uk = (0, B.createContext)(null),
                uD = function() {
                    var e = (0, B.useContext)(uk);
                    if (null === e) throw Error("System feedback context was not provided in the current scope!");
                    return e
                },
                uA = function e() {
                    var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                        baseUrl: ""
                    };
                    ei(this, e), z(this, "configuration", void 0), z(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
                },
                uR = function() {
                    function e() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : new uA;
                        ei(this, e), z(this, "configuration", void 0), z(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
                    }
                    return ep(e, [{
                        key: "sendEvent",
                        value: function(e) {
                            var t = e.localTime,
                                n = e.target,
                                r = e.eventType,
                                i = e.context,
                                a = e.additionalProperties,
                                o = e.currentUrl,
                                s = e.guestId,
                                u = e.sessionId,
                                c = t.toISOString(),
                                l = new URL("".concat(this.baseUrl, "/pe"));
                            return l.searchParams.append("t", n), l.searchParams.append("evt", r), l.searchParams.append("ctx", i), l.searchParams.append("lt", c), l.searchParams.append("url", o || window.location.href), void 0 !== s && l.searchParams.append("gid", s), void 0 !== u && l.searchParams.append("sid", u), void 0 !== a && Object.keys(a).forEach(function(e) {
                                var t;
                                l.searchParams.append(e, (null != (t = a[e]) ? t : "").toString())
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
                            return tj(function() {
                                var n;
                                return tU(this, function(r) {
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
                                a = e.additionalProperties,
                                o = e.currentUrl,
                                s = e.guestId,
                                u = e.sessionId,
                                c = t.toISOString(),
                                l = new URL("".concat(this.baseUrl, "/e.png"));
                            return l.searchParams.append("t", n), l.searchParams.append("evt", r), l.searchParams.append("ctx", i), l.searchParams.append("lt", c), l.searchParams.append("url", o || window.location.href), void 0 !== s && l.searchParams.append("gid", s), void 0 !== u && l.searchParams.append("sid", u), void 0 !== a && Object.keys(a).forEach(function(e) {
                                var t;
                                l.searchParams.append(e, (null != (t = a[e]) ? t : "").toString())
                            }), l
                        }
                    }]), e
                }(),
                uM = G.EnvironmentUrls.domain,
                u_ = ((x = {}).INVALID = "INVALID", x.PAGE_LOAD = "PAGE_LOAD", x.VIEW_ACTIVE = "VIEW_ACTIVE", x.VIEW_INACTIVE = "VIEW_INACTIVE", x.CLICK_CANCEL = "CLICK_CANCEL", x.CANCEL_SUCCESS = "CANCEL_SUCCESS", x.EMAIL_REFERER_PAGE_LOAD = "EMAIL_REFERER_PAGE_LOAD", x.CLICK_EDIT_PAYMENT_METHOD = "CLICK_EDIT_PAYMENT_METHOD", x.CLICK_UPDATE_PAYMENT_METHOD = "CLICK_UPDATE_PAYMENT_METHOD", x.UPDATE_PAYMENT_METHOD_SUCCESS = "UPDATE_PAYMENT_METHOD_SUCCESS", x.UPDATE_PAYMENT_METHOD_EXPIRATION_SUCCESS = "UPDATE_PAYMENT_METHOD_EXPIRATION_SUCCESS", x.UPDATE_PAYMENT_METHOD_ADD_CARD_CLICKED = "UPDATE_PAYMENT_METHOD_ADD_CARD_CLICKED", x.UPDATE_PAYMENT_METHOD_ADD_CARD_SUCCESS = "UPDATE_PAYMENT_METHOD_ADD_CARD_SUCCESS", x.UPDATE_PAYMENT_METHOD_FAILURE = "UPDATE_PAYMENT_METHOD_FAILURE", x.UPDATE_PAYMENT_METHOD_EXPIRATION_FAILURE = "UPDATE_PAYMENT_METHOD_EXPIRATION_FAILURE", x.UPDATE_PAYMENT_METHOD_ADD_CARD_FAILURE = "UPDATE_PAYMENT_METHOD_ADD_CARD_FAILURE", x.RESUBSCRIBE_SUCCESS = "RESUBSCRIBE_SUCCESS", x.CLICK_RESUBSCRIBE = "CLICK_RESUBSCRIBE", x),
                uO = new uR(new uA({
                    baseUrl: "https://ecsv2.".concat(uM, "/www")
                })),
                uL = function(e, t) {
                    var n = {
                        userAction: e
                    };
                    if (t) {
                        var r = Z(t.subscriptionTargetKey.split("-"), 2),
                            i = r[0],
                            a = r[1];
                        if (!i || !a) return null;
                        n.subscriptionProviderId = "Roblox" === t.subscriptionProviderName ? "Roblox" : t.providerId, n.subscriptionProductTypePrefix = i, n.subscriptionId = a, n.localizedSubscriptionName = t.name, n.isActive = t.expiration > new Date
                    }
                    var o = {
                        target: "www",
                        localTime: new Date,
                        eventType: "SubscriptionManagement",
                        context: "",
                        additionalProperties: Y({}, n)
                    };
                    if (u7.has(e)) {
                        var s = u7.get(e);
                        void 0 !== s && (0, tB.fireEvent)(s)
                    }
                    return uO.sendEventViaImg(o)
                },
                uj = "UserHasNoSubscription",
                uU = "CancelSubscriptionButtonClicked",
                uB = "PaymentFailureEmailDirectLink",
                uH = "SubscriptionsClickUpdatePaymentMethod",
                uF = "SubscriptionsUpdatePaymentMethodSuccess",
                uV = "SubscriptionsUpdatePaymentMethodFailure",
                uG = "SubscriptionsUpdatePaymentMethodAddCardClicked",
                uq = "SubscriptionsUpdatePaymentMethodAddCardSuccess",
                uz = "SubscriptionsUpdatePaymentMethodAddCardFailed",
                uY = "SubscriptionsUpdatePaymentMethodAddLimitedCardSuccess",
                uK = "SubscriptionsClickResubscribe",
                uW = "SubscriptionsResubscribeSuccess",
                uX = "GetUserPremiumSubscriptionCalled",
                uQ = "GetUserPremiumSubscriptionSucceeded",
                uZ = "GetUserPremiumSubscriptionFailed",
                uJ = "GetSavedPaymentProfilesCalled",
                u$ = "GetSavedPaymentProfilesSucceeded",
                u0 = "GetSavedPaymentProfilesFailed",
                u1 = "DeleteSavedPaymentProfileCalled",
                u2 = "DeleteSavedPaymentProfileSucceeded",
                u4 = "DeleteSavedPaymentProfileFailed",
                u3 = "UpdateSavedPaymentProfileCalled",
                u5 = "UpdateSavedPaymentProfileSucceeded",
                u6 = "UpdateSavedPaymentProfileFailed",
                u7 = new Map([
                    [u_.CLICK_UPDATE_PAYMENT_METHOD, uH],
                    [u_.UPDATE_PAYMENT_METHOD_SUCCESS, uF],
                    [u_.UPDATE_PAYMENT_METHOD_FAILURE, uV],
                    [u_.EMAIL_REFERER_PAGE_LOAD, uB],
                    [u_.UPDATE_PAYMENT_METHOD_ADD_CARD_CLICKED, uG],
                    [u_.UPDATE_PAYMENT_METHOD_ADD_CARD_SUCCESS, uq],
                    [u_.UPDATE_PAYMENT_METHOD_ADD_CARD_FAILURE, uz],
                    [u_.CLICK_RESUBSCRIBE, uK],
                    [u_.RESUBSCRIBE_SUCCESS, uW]
                ]),
                u8 = function(e) {
                    var t = e.className,
                        n = e.subscription,
                        r = e.onCancel,
                        i = e.isPremium,
                        a = void 0 !== i && i,
                        o = (0, tD.useTranslation)().translate,
                        s = Z((0, B.useState)(!1), 2),
                        u = s[0],
                        c = s[1],
                        l = Z((0, B.useState)(!1), 2),
                        d = l[0],
                        p = l[1],
                        f = Z((0, B.useState)(!1), 2),
                        h = f[0],
                        m = f[1],
                        v = uD().systemFeedbackService,
                        b = tH.deviceMeta.getDeviceMeta();
                    (0, B.useEffect)(function() {
                        iV(n.renewal, n.expiration) && c(!0)
                    }, [n.renewal, n.expiration]);
                    var g = n.renewal.toLocaleDateString(void 0, {
                        day: "2-digit",
                        month: "short",
                        year: "numeric"
                    });
                    return (0, U.jsxs)(H().Fragment, {
                        children: [!u && (!a || n.purchasePlatform === rp.DESKTOP || n.purchasePlatform === rp.ANDROID_APP && (null == b ? void 0 : b.isAndroidApp)) && (0, U.jsx)(uI, {
                            className: t,
                            variant: "Standard",
                            onClick: function() {
                                a || uL(u_.CLICK_CANCEL, n), p(!0)
                            },
                            children: o("Action.CancelRenewal")
                        }), (0, U.jsxs)(ic.Modal, {
                            show: d,
                            onHide: function() {
                                return p(!1)
                            },
                            children: [(0, U.jsx)(ic.Modal.Header, {
                                className: "cancel-modal-header",
                                title: o("Action.CancelSubscription"),
                                showCloseButton: !0,
                                onClose: function() {
                                    return p(!1)
                                }
                            }), (0, U.jsx)(ic.Modal.Body, {
                                children: n.productType === n2 ? (0, U.jsxs)(H().Fragment, {
                                    children: [(0, U.jsx)("p", {
                                        children: o("Message.Subscriptions.PlusCancelBody", {
                                            subscriptionExpirationDate: g
                                        })
                                    }), (0, U.jsx)("p", {
                                        children: o("Message.Subscriptions.PlusCancelBody2")
                                    })]
                                }) : o("Message.Subscriptions.AccessUntil", {
                                    subscriptionExpirationDate: g
                                })
                            }), (0, U.jsxs)(ic.Modal.Footer, {
                                className: "cancel-modal-footer",
                                children: [(0, U.jsx)("button", {
                                    type: "button",
                                    className: "btn-secondary-md btn-full-width",
                                    onClick: function() {
                                        return p(!1)
                                    },
                                    children: o("Action.Subscriptions.StopCancel")
                                }), (0, U.jsx)("button", {
                                    type: "button",
                                    className: "btn-cta-md btn-full-width",
                                    onClick: function() {
                                        var e, t, i;
                                        if (a) {
                                            if ((0, tB.fireEvent)(uU), n.purchasePlatform === rp.ANDROID_APP && (null == b ? void 0 : b.isAndroidApp)) {
                                                window.location.href = "https://play.google.com/store/account/subscriptions";
                                                return
                                            }
                                            t = tH.authenticatedUser.id, e = tj(function() {
                                                var e;
                                                return tU(this, function(n) {
                                                    switch (n.label) {
                                                        case 0:
                                                            return e = rE.url.cancelPremiumSubscription(t), [4, tF.httpService.post(e)];
                                                        case 1:
                                                            return n.sent(), [2]
                                                    }
                                                })
                                            })()
                                        } else i = n.subscriptionTargetKey, e = tj(function() {
                                            var e;
                                            return tU(this, function(t) {
                                                switch (t.label) {
                                                    case 0:
                                                        return e = rE.url.cancelSubscription(i), [4, tF.httpService.post(e)];
                                                    case 1:
                                                        return t.sent(), [2]
                                                }
                                            })
                                        })();
                                        p(!1), e.then(function() {
                                            v.success(o("Response.Subscriptions.CancelSuccess")), c(!0), r && r(a, n.subscriptionTargetKey), a || uL(u_.CANCEL_SUCCESS, n)
                                        }).catch(function() {
                                            return m(!0)
                                        })
                                    },
                                    children: o("Action.Subscriptions.CancelSubscription")
                                })]
                            })]
                        }), (0, U.jsxs)(ic.Modal, {
                            show: h,
                            onHide: function() {
                                return m(!1)
                            },
                            children: [(0, U.jsx)(ic.Modal.Header, {
                                className: "cancel-modal-header",
                                title: o("Heading.Dialog.DefaultError"),
                                showCloseButton: !0,
                                onClose: function() {
                                    return m(!1)
                                }
                            }), (0, U.jsxs)(ic.Modal.Body, {
                                className: "cancel-error-body",
                                children: [o("Response.Subscriptions.CancelUnknownError"), (0, U.jsx)("span", {
                                    className: "icon-status-alert-xl"
                                })]
                            }), (0, U.jsx)(ic.Modal.Footer, {
                                className: "cancel-modal-footer",
                                children: (0, U.jsx)("button", {
                                    type: "button",
                                    className: "btn-cta-md btn-full-width",
                                    onClick: function() {
                                        return m(!1)
                                    },
                                    children: o("Action.Dialog.Success")
                                })
                            })]
                        })]
                    })
                },
                u9 = function(e) {
                    var t = e.className,
                        n = e.subscription,
                        r = e.onResubscribe,
                        i = e.isPremium,
                        a = void 0 !== i && i,
                        o = e.assumeEligible,
                        s = void 0 !== o && o,
                        u = (0, tD.useTranslation)().translate,
                        c = Z((0, B.useState)(s), 2),
                        l = c[0],
                        d = c[1],
                        p = Z((0, B.useState)(!1), 2),
                        f = p[0],
                        h = p[1],
                        m = Z((0, B.useState)(!1), 2),
                        v = m[0],
                        b = m[1],
                        g = uD().systemFeedbackService;
                    (0, B.useEffect)(function() {
                        if (!s) {
                            var e;
                            (e = {
                                subscriptionProductTargetKey: n.subscriptionTargetKey
                            }, tj(function() {
                                return tU(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return t.trys.push([0, 2, , 3]), [4, tF.httpService.get(rE.url.getSubscriptionResubscribeEligibility(e.subscriptionProductTargetKey))];
                                        case 1:
                                            return [2, t.sent().data];
                                        case 2:
                                            return t.sent(), [2, {
                                                canResubscribe: !1
                                            }];
                                        case 3:
                                            return [2]
                                    }
                                })
                            })()).then(function(e) {
                                e && d(e.canResubscribe)
                            }).catch(function() {
                                d(!1)
                            })
                        }
                    }, [n.subscriptionTargetKey, s]);
                    var y = n.expiration.toLocaleDateString(void 0, {
                            day: "2-digit",
                            month: "short",
                            year: "numeric"
                        }),
                        w = a ? iK(n) : n.subscriptionPeriod || rh.MONTH,
                        E = a ? void 0 : n.periodCount,
                        P = !a && "priceInRobux" in n ? n.priceInRobux : null,
                        S = null != P && P > 0,
                        x = a ? iW(n) : iZ(n, u);
                    return (0, U.jsxs)(H().Fragment, {
                        children: [l && (0, U.jsx)(uI, {
                            className: t,
                            "data-testid": "resubscribe",
                            variant: "Standard",
                            onClick: function() {
                                !a && "subscriptionTargetKey" in n && uL(u_.CLICK_RESUBSCRIBE, n), h(!0)
                            },
                            children: u("Action.Resubscribe")
                        }), (0, U.jsxs)(ic.Modal, {
                            show: f,
                            onHide: function() {
                                return h(!1)
                            },
                            children: [(0, U.jsx)(ic.Modal.Header, {
                                className: "resubscribe-modal-header",
                                title: u("Action.Resubscribe"),
                                showCloseButton: !0,
                                onClose: function() {
                                    return h(!1)
                                }
                            }), (0, U.jsx)(ic.Modal.Body, {
                                className: "resubscribe-modal-body",
                                children: function() {
                                    if (S) return (0, U.jsx)("div", {
                                        children: (0, U.jsxs)("div", {
                                            className: "description-top",
                                            children: [(0, U.jsx)("span", {
                                                children: u("Message.Subscriptions.ResubscribeConfirmationP1", {
                                                    subscriptionName: x,
                                                    subscriptionRenewalDate: y
                                                })
                                            }), " ", (0, U.jsxs)("span", {
                                                children: [u("Message.Subscriptions.ResubscribeConfirmationP2"), " "]
                                            }), (0, U.jsx)(iM, {
                                                priceInRobux: P
                                            })]
                                        })
                                    });
                                    if (n.cardInfo) {
                                        var e = "****".concat(n.cardInfo.last4Digits);
                                        return (0, U.jsxs)("div", {
                                            children: [(0, U.jsxs)("div", {
                                                className: "description-top",
                                                children: [(0, U.jsx)("span", {
                                                    children: u("Message.Subscriptions.ResubscribeConfirmationP1", {
                                                        subscriptionName: x,
                                                        subscriptionRenewalDate: y
                                                    })
                                                }), (0, U.jsxs)("div", {
                                                    className: "resubscribe-payment-container",
                                                    children: [(0, U.jsx)("span", {
                                                        className: iu()("resubscribe-card-icon", iF(n.purchasePlatform, n.paymentProvider, n.cardInfo))
                                                    }), (0, U.jsx)("span", {
                                                        className: "card-four-digits",
                                                        children: e
                                                    })]
                                                }), (0, U.jsxs)("span", {
                                                    children: [u("Message.Subscriptions.ResubscribeConfirmationP2"), " "]
                                                }), (0, U.jsx)(iR, {
                                                    price: n.price,
                                                    period: w,
                                                    periodCount: E,
                                                    className: "resubscribe"
                                                })]
                                            }), (0, U.jsx)("div", {
                                                className: "description-bottom",
                                                children: u("Message.Subscriptions.ResubscribeConfirmationP3")
                                            })]
                                        })
                                    }
                                    return (0, U.jsx)("div", {})
                                }()
                            }), (0, U.jsxs)(ic.Modal.Footer, {
                                className: "resubscribe-modal-footer",
                                children: [(0, U.jsx)("button", {
                                    type: "button",
                                    className: "btn-secondary-md btn-full-width",
                                    onClick: function() {
                                        return h(!1)
                                    },
                                    children: u("Action.Cancel")
                                }), (0, U.jsx)("button", {
                                    type: "button",
                                    className: "btn-cta-md btn-full-width",
                                    onClick: function() {
                                        var e;
                                        h(!1), (e = {
                                            subscriptionProductTargetKey: n.subscriptionTargetKey
                                        }, tj(function() {
                                            var t;
                                            return tU(this, function(n) {
                                                switch (n.label) {
                                                    case 0:
                                                        return t = rE.url.resubscribeSubscription(e.subscriptionProductTargetKey), [4, tF.httpService.post(t)];
                                                    case 1:
                                                        return n.sent(), [2]
                                                }
                                            })
                                        })()).then(function() {
                                            g.success(u("Response.Subscriptions.ResubscribeSuccess")), d(!1), r && r(a, "subscriptionTargetKey" in n ? n.subscriptionTargetKey : void 0), !a && "subscriptionTargetKey" in n && uL(u_.RESUBSCRIBE_SUCCESS, n)
                                        }).catch(function() {
                                            return b(!0)
                                        })
                                    },
                                    children: u("Action.Resubscribe")
                                })]
                            })]
                        }), (0, U.jsxs)(ic.Modal, {
                            show: v,
                            onHide: function() {
                                return b(!1)
                            },
                            children: [(0, U.jsx)(ic.Modal.Header, {
                                className: "resubscribe-modal-header",
                                title: u("Heading.Dialog.DefaultError"),
                                showCloseButton: !0,
                                onClose: function() {
                                    return b(!1)
                                }
                            }), (0, U.jsxs)(ic.Modal.Body, {
                                className: "resubscribe-error-body",
                                children: [u("Error.GenericError"), (0, U.jsx)("span", {
                                    className: "icon-status-alert-xl"
                                })]
                            }), (0, U.jsx)(ic.Modal.Footer, {
                                className: "resubscribe-modal-footer",
                                children: (0, U.jsx)("button", {
                                    type: "button",
                                    className: "btn-cta-md btn-full-width",
                                    onClick: function() {
                                        return b(!1)
                                    },
                                    children: u("Action.Dialog.Success")
                                })
                            })]
                        })]
                    })
                },
                ce = {
                    Large: "size-1200",
                    Medium: "size-1000",
                    Small: "size-800",
                    XSmall: "size-600"
                },
                ct = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-700"
                },
                cn = {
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
                cr = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-alert",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                ci = {
                    Emphasis: "bg-action-standard",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                ca = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-shift-300",
                    OverMedia: "bg-over-media-0"
                },
                co = {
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
                cs = {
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
                cu = (0, B.forwardRef)(function(e, t) {
                    var n, r = eI([e, t]),
                        i = r[0],
                        a = r.slice(1),
                        o = i.className,
                        s = i.icon,
                        u = i.ariaLabel,
                        c = i.isDisabled,
                        l = void 0 !== c && c,
                        d = i.isCircular,
                        p = i.isSelected,
                        f = i.size,
                        h = void 0 === f ? "Large" : f,
                        m = i.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        b = i.iconColor,
                        g = void 0 === b ? "Default" : b,
                        y = i.asChild,
                        w = i.children,
                        E = eC(i, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                        P = Z(a, 1)[0];
                    n = l ? ci[v] : void 0 !== p && p ? ca[v] : cr[v];
                    var S = id("foundation-web-icon-button", l ? ib : [im, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", ce[h], cn[h][void 0 !== d && d ? "circular" : "square"], n, o),
                        x = H().createElement(H().Fragment, null, H().createElement(iv, null), H().createElement("span", {
                            className: id("icon", s, ct[h], l ? cs[g][v] : co[g][v])
                        }));
                    if (y) {
                        E.as;
                        var T = eC(E, ["as"]),
                            C = H().Children.only(w);
                        return H().createElement(af, J(Y({
                            ref: P
                        }, T), {
                            className: S,
                            "aria-label": u,
                            "aria-disabled": l || void 0
                        }), H().cloneElement(C, {}, x))
                    }
                    if ("a" === E.as) {
                        E.as;
                        var N = E.href,
                            I = eC(E, ["as", "href"]);
                        return H().createElement("a", J(Y({
                            ref: P
                        }, I), {
                            "aria-label": u,
                            "aria-disabled": l,
                            href: l ? void 0 : N,
                            className: S
                        }), x)
                    }
                    E.as;
                    var k = eC(E, ["as"]);
                    return H().createElement("button", J(Y({
                        ref: P,
                        type: "button"
                    }, k), {
                        "aria-label": u,
                        disabled: l,
                        className: S
                    }), x)
                }),
                cc = function(e) {
                    var t = e.purchasePlatform,
                        n = e.paymentProvider,
                        r = e.cardInfo,
                        i = e.creditBalance,
                        a = e.isPaymentProfileEditingAllowed,
                        o = e.onEditClick,
                        s = (0, tD.useTranslation)().translate;
                    (0, B.useEffect)(function() {
                        window.dispatchEvent(new CustomEvent("price-tag:render", {
                            detail: {
                                tagClassName: "remaining-credit-balance text-description",
                                targetSelector: ".credit-balance-price-tag"
                            }
                        }))
                    }, [i]);
                    var u = null;
                    if ((t === rm.DESKTOP || t === rp.DESKTOP) && r && n === rb.STRIPE) {
                        var c = new Date(r.expYear, r.expMonth - 1),
                            l = "".concat(s("Label.SavedCreditCard.Exp"), " ").concat(c.toLocaleDateString(void 0, {
                                month: "2-digit",
                                year: "2-digit"
                            })),
                            d = "****".concat(r.last4Digits);
                        u = (0, U.jsxs)(B.Fragment, {
                            children: [(0, U.jsx)("span", {
                                className: "card-four-digits",
                                children: d
                            }), (0, U.jsx)("span", {
                                className: "card-expiraton text-description",
                                children: l
                            }), n === rb.STRIPE && a && (0, U.jsx)(cu, {
                                className: "edit-payment-method-button",
                                icon: "icon-regular-pencil-square",
                                ariaLabel: s("Action.EditPaymentMethod"),
                                title: s("Action.EditPaymentMethod"),
                                size: "Small",
                                variant: "Utility",
                                onClick: o
                            })]
                        })
                    } else if (t === rm.DESKTOP && n === rb.CREDITBALANCE) u = (0, U.jsxs)("span", {
                        className: "purchase-platform-text text-description",
                        children: [(0, U.jsx)("span", {
                            className: "font-bold text-emphasis credit-label",
                            children: s("Label.RobloxCredit")
                        }), (0, U.jsxs)("span", {
                            children: [s("Label.Balance"), ":"]
                        }), (0, U.jsx)("span", {
                            className: "credit-balance-price-tag",
                            "data-amount": i.creditBalance,
                            "data-currency-code": i.currencyCode
                        })]
                    });
                    else {
                        var p = "";
                        switch (t) {
                            case rm.DESKTOP:
                                p = n === rb.BRAINTREE ? s("Label.Subscriptions.PaypalPayment") || "Paypal" : s("Label.Subscriptions.DesktopPayment");
                                break;
                            case rm.APPLE:
                                p = s("Label.Subscriptions.ApplePayment");
                                break;
                            case rm.GOOGLE:
                                p = s("Label.Subscriptions.GooglePayment")
                        }
                        u = (0, U.jsx)("span", {
                            className: "purchase-platform-text text-description",
                            children: p
                        })
                    }
                    return (0, U.jsxs)("div", {
                        className: "payment-method-container",
                        children: [(0, U.jsx)("span", {
                            className: iu()("card-icon", iF(t, n, r))
                        }), u]
                    })
                },
                cl = [],
                cd = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = e.subscriptionId,
                        n = e.enabled,
                        r = void 0 === n || n,
                        i = (0, tR.useQueryClient)(),
                        a = (0, tR.useQuery)({
                            queryKey: ud(null != t ? t : ""),
                            enabled: r,
                            refetchIntervalInBackground: !0,
                            refetchInterval: function(e, t) {
                                var n, r = i.getQueryData(up());
                                if (!r) return !1;
                                var a = t.state.dataUpdateCount + t.state.errorUpdateCount - r.startingUpdateCount;
                                return (null != (n = null == e ? void 0 : e.length) ? n : 0) > 0 || a >= 6 ? (i.setQueryData(up(), null), !1) : 1e3 * Math.pow(2, Math.max(a - 1, 0))
                            },
                            queryFn: function() {
                                return tj(function() {
                                    return tU(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return [4, us.subscriptionsV2ListAvailableSubscriptionProducts({
                                                    productType: n2,
                                                    includePurchased: !1,
                                                    includeBundles: !0,
                                                    includePlanChanges: !0,
                                                    subscriptionId: t
                                                })];
                                            case 1:
                                                return [2, e.sent().products.toSorted(function(e, t) {
                                                    return ug(e) - ug(t)
                                                })]
                                        }
                                    })
                                })()
                            }
                        }),
                        o = a.data,
                        s = a.isLoading;
                    return {
                        planChangeProducts: null != o ? o : cl,
                        isLoading: r && s
                    }
                },
                cp = function() {
                    var e = (0, tR.useQueryClient)();
                    return (0, tR.useMutation)({
                        mutationFn: function(e) {
                            var t = e.subscriptionId,
                                n = e.planChangeId;
                            return us.subscriptionsV2ReserveSubscriptionPlanChange({
                                subscriptionId: t,
                                reserveSubscriptionPlanChangeRequest: {
                                    planChangeId: n
                                }
                            })
                        },
                        onSuccess: function(t, n) {
                            var r = n.subscriptionId,
                                i = n.planChangeId,
                                a = n.targetSubscriptionProductKey,
                                o = n.targetProduct;
                            return tj(function() {
                                return tU(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, e.cancelQueries({
                                                queryKey: uf(r)
                                            })];
                                        case 1:
                                            return t.sent(), e.setQueryData(uf(r), {
                                                planChangeId: i,
                                                targetSubscriptionProductKey: a,
                                                scheduledTimestampMs: null
                                            }), e.setQueryData(uh(a.id), o), [2]
                                    }
                                })
                            })()
                        }
                    })
                },
                cf = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                ch = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                cm = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        a = eC(e, ["variant", "size", "isCircular", "className"]);
                    return H().createElement("button", Y({
                        type: "button",
                        className: id("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", im, ch[t], cf[n], r && "radius-circle", i)
                    }, a), H().createElement(iv, null), H().createElement(ih, {
                        name: "icon-regular-x",
                        size: n
                    }))
                },
                cv = (0, B.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                cb = function() {
                    var e = (0, B.useContext)(cv);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                cg = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                cy = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                cw = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                cE = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        a = e.type,
                        o = void 0 === a ? "Default" : a,
                        s = e.isModal,
                        u = e.hasCloseAffordance,
                        c = e.closeLabel,
                        l = e.hasMarginTop,
                        d = void 0 === l || l,
                        p = e.hasMarginBottom,
                        f = void 0 === p || p,
                        h = e.hasDescription,
                        m = void 0 !== h && h,
                        v = e.experimentalDisablePointerEventsStylingOnBody,
                        b = void 0 !== v && v,
                        g = (0, B.useMemo)(function() {
                            return {
                                size: i,
                                isModal: s,
                                type: o,
                                hasCloseAffordance: u,
                                closeLabel: c,
                                hasMarginTop: d,
                                hasMarginBottom: f,
                                hasDescription: m
                            }
                        }, [i, s, o, u, c, d, f, m]);
                    return (0, B.useEffect)(function() {
                        b && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [b, t]), H().createElement(cv.Provider, {
                        value: g
                    }, H().createElement(oO, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            cE.displayName = "Dialog";
            var cP = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    a = e.overlayStyle,
                    o = e.onOpenAutoFocus,
                    s = eC(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    u = cb(),
                    c = u.size,
                    l = u.isModal,
                    d = u.hasCloseAffordance,
                    p = u.closeLabel,
                    f = u.hasDescription,
                    h = id("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", l && "bg-common-backdrop", i),
                    m = id("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return H().createElement(oF, null, H().createElement(oG, {
                    className: h,
                    style: a
                }, H().createElement(oK, Y({
                    className: m,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: o
                }, !f && {
                    "aria-describedby": void 0
                }, s), d && H().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, H().createElement(o1, {
                    asChild: !0
                }, H().createElement(cm, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": p
                }))), t)))
            };
            cP.displayName = "DialogContent";
            var cS = function(e) {
                var t = e.children,
                    n = e.className,
                    r = eC(e, ["children", "className"]),
                    i = cb(),
                    a = i.size,
                    o = i.hasMarginTop,
                    s = i.hasMarginBottom,
                    u = id(cg[a], o && cy[a], s && cw[a], n);
                return H().createElement("div", Y({
                    className: u
                }, r), t)
            };
            cS.displayName = "DialogBody";
            var cx = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = eC(e, ["children", "className", "hidden"]),
                    a = H().createElement(oJ, Y({
                        className: n
                    }, i), t);
                return r ? H().createElement(sn, null, a) : a
            };
            cx.displayName = "DialogTitle";
            var cT = function(e) {
                var t = e.children,
                    n = e.className,
                    r = eC(e, ["children", "className"]),
                    i = cb().size,
                    a = id(cg[i], cw[i], n);
                return H().createElement("div", Y({
                    className: a
                }, r), t)
            };
            cT.displayName = "DialogFooter";
            var cC = new Set(["_self", "_parent", "_top"]),
                cN = {
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                cI = {
                    Standard: "content-emphasis",
                    Emphasis: "content-emphasis",
                    Inverse: "content-inverse-default"
                },
                ck = (0, B.forwardRef)(function(e, t) {
                    var n, r, i, a = eI([e, t]),
                        o = a[0],
                        s = a.slice(1),
                        u = o.children,
                        c = o.className,
                        l = o.size,
                        d = o.color,
                        p = o.variant,
                        f = o.underline,
                        h = void 0 === f ? "hover" : f,
                        m = o.isExternal,
                        v = o.asChild,
                        b = eC(o, ["children", "className", "size", "color", "variant", "underline", "isExternal", "asChild"]),
                        g = Z(s, 1)[0],
                        y = (n = null != (i = b.as) ? i : "a", r = "button" === b.as ? void 0 : b.target, void 0 !== m ? m : "button" !== n && void 0 !== r && !cC.has(r)),
                        w = id("foundation-web-link", "button" === b.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === (void 0 === p ? "Standalone" : p) || y) && "inline-flex items-center gap-xsmall", void 0 !== l && cN[l], cI[void 0 === d ? "Emphasis" : d], "always" === h ? "underline" : "no-underline", "hover" === h && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", c),
                        E = y ? H().createElement("span", {
                            "aria-hidden": !0,
                            "data-testid": "foundation-web-icon",
                            className: id("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
                        }) : null;
                    if (v) {
                        b.as;
                        var P = eC(b, ["as"]),
                            S = H().Children.only(u);
                        return H().isValidElement(S) ? H().createElement(af, J(Y({
                            ref: g
                        }, P), {
                            className: w
                        }), H().cloneElement(S, {}, H().createElement(H().Fragment, null, S.props.children, E))) : null
                    }
                    if ("button" === b.as) {
                        b.as;
                        var x = b.type,
                            T = eC(b, ["as", "type"]);
                        return H().createElement("button", J(Y({
                            ref: g,
                            type: null != x ? x : "button"
                        }, T), {
                            className: w
                        }), u, E)
                    }
                    b.as;
                    var C = eC(b, ["as"]);
                    return H().createElement("a", J(Y({
                        ref: g
                    }, C), {
                        className: w
                    }), u, E)
                });
            ck.displayName = "Link";
            var cD = "__FN_nvfToKPAOuiV__",
                cA = new RegExp("".concat(cD, "(\\d+)\\|")),
                cR = function(e, t, n, r) {
                    var i = Y({}, r),
                        a = {};
                    null == n || n.forEach(function(e, t) {
                        var n = t.toString(),
                            r = "".concat(cD).concat(n, "|"),
                            o = "".concat("__FN_END_nvfToKPAOuiV__").concat(n, "|");
                        i[e.opening] = r, i[e.closing] = o, a[n] = {
                            start: r,
                            end: o,
                            render: e.render,
                            used: !1
                        }
                    });
                    var o = e(t, i),
                        s = function(e) {
                            var n = [],
                                r = cA.exec(e);
                            if (!r) return [e];
                            r.index > 0 && n.push(e.slice(0, r.index));
                            var i = r[1] && a[r[1]];
                            if (!i) return console.warn("Unexpected malformed segment", t), [];
                            i.used = !0;
                            var o = e.indexOf(i.end);
                            if (-1 === o) return console.warn("Unexpected malformed segment", t), [];
                            var u = e.slice(r.index + r[0].length, o),
                                c = i.render(s(u));
                            Array.isArray(c) ? n.push.apply(n, ec(c)) : n.push(c);
                            var l = e.slice(o + i.end.length);
                            return l.length > 0 && n.push.apply(n, ec(s(l))), n
                        },
                        u = s(o).filter(function(e) {
                            return "" !== e
                        });
                    return Object.values(a).some(function(e) {
                        return !e.used
                    }) ? (console.warn("Unused segments found", t), []) : u.map(function(e, t) {
                        return (0, U.jsx)(B.Fragment, {
                            children: e
                        }, t)
                    })
                },
                cM = function(e) {
                    var t = e.open,
                        n = e.description,
                        r = e.isConfirming,
                        i = e.onConfirm,
                        a = e.onOpenChange,
                        o = sT("Feature.RobloxSubscription");
                    return (0, U.jsx)(cE, {
                        closeLabel: o("Action.Close"),
                        hasCloseAffordance: !0,
                        isModal: !0,
                        open: t,
                        size: "Small",
                        onOpenChange: a,
                        children: (0, U.jsxs)(cP, {
                            children: [(0, U.jsxs)(cS, {
                                className: "gap-small flex flex-col",
                                children: [(0, U.jsx)(cx, {
                                    className: "text-heading-small content-emphasis",
                                    children: o("Header.PlanChangeDialogTitle")
                                }), (0, U.jsx)("p", {
                                    className: "text-body-medium content-default",
                                    children: n
                                })]
                            }), (0, U.jsxs)(cT, {
                                className: "gap-medium flex flex-col",
                                children: [(0, U.jsx)(uI, {
                                    className: "width-full",
                                    isLoading: r,
                                    size: "Medium",
                                    variant: "Emphasis",
                                    onClick: i,
                                    children: o("Action.Confirm")
                                }), (0, U.jsx)("p", {
                                    className: "text-body-small content-default",
                                    children: cR(function(e, t) {
                                        return o("Description.PlanChangeLegal", t)
                                    }, "Description.PlanChangeLegal", [{
                                        opening: "linkStart",
                                        closing: "linkEnd",
                                        render: function(e) {
                                            return (0, U.jsx)(ck, {
                                                href: iX,
                                                rel: "noopener noreferrer",
                                                size: "Small",
                                                target: "_blank",
                                                underline: "always",
                                                variant: "Inline",
                                                children: e
                                            })
                                        }
                                    }])
                                })]
                            })]
                        })
                    })
                },
                c_ = {
                    Comfortable: "padding-xlarge",
                    Default: "padding-large",
                    Compact: "padding-medium"
                },
                cO = {
                    Comfortable: "gap-large",
                    Default: "gap-large",
                    Compact: "gap-medium"
                },
                cL = {
                    Comfortable: "text-heading-medium",
                    Default: "text-heading-medium",
                    Compact: "text-heading-small"
                },
                cj = {
                    Comfortable: "radius-large",
                    Default: "radius-large",
                    Compact: "radius-medium"
                },
                cU = {
                    Comfortable: "max-width-[480px]",
                    Default: "max-width-[320px]",
                    Compact: "max-width-[280px]"
                },
                cB = {
                    Comfortable: "min-height-[calc(var(--size-2700)*2)]",
                    Default: "min-height-[calc(var(--size-2600)*2)]",
                    Compact: "min-height-[calc(var(--size-2300)*2)]"
                },
                cH = {
                    Comfortable: "gap-small",
                    Default: "gap-small",
                    Compact: "gap-[var(--size-150)]"
                },
                cF = (0, B.forwardRef)(function(e, t) {
                    var n = eI([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.title,
                        o = r.description,
                        s = r.eyebrow,
                        u = r.leading,
                        c = r.badge,
                        l = r.children,
                        d = r.trailing,
                        p = r.mediaRight,
                        f = r.mediaBottom,
                        h = r.variant,
                        m = r.density,
                        v = void 0 === m ? "Comfortable" : m,
                        b = r.className,
                        g = eC(r, ["title", "description", "eyebrow", "leading", "badge", "children", "trailing", "mediaRight", "mediaBottom", "variant", "density", "className"]),
                        y = Z(i, 1)[0],
                        w = c_[v],
                        E = u || void 0 !== a || c,
                        P = s || E || o;
                    return H().createElement("div", Y({
                        ref: y,
                        className: id("foundation-web-card relative flex flex-col width-full clip text-align-x-start", cj[v], "Standard" === (void 0 === h ? "Standard" : h) ? "bg-none stroke-standard stroke-default" : "bg-shift-200", b)
                    }, g), H().createElement("div", {
                        className: id(p ? "grid [grid-template-columns:minmax(0,1fr)_auto]" : "flex", "width-full min-width-0")
                    }, H().createElement("div", {
                        className: id("flex flex-col fill min-width-0", cO[v], w)
                    }, P && H().createElement("div", {
                        className: id("flex flex-col min-width-0", cU[v])
                    }, s && H().createElement("div", {
                        className: "text-body-medium content-default"
                    }, s), E && H().createElement("div", {
                        className: "flex items-center gap-small min-width-0 padding-y-xxsmall"
                    }, (u || void 0 !== a) && H().createElement("div", {
                        className: id("flex items-center min-width-0", cH[v])
                    }, u && H().createElement("div", {
                        className: "flex items-center shrink-0"
                    }, u), void 0 !== a && H().createElement("div", {
                        className: id("content-emphasis min-width-0 text-truncate-split", cL[v])
                    }, a)), c && H().createElement("div", {
                        className: "flex items-center shrink-0"
                    }, c)), o && H().createElement("div", {
                        className: "text-body-medium content-default text-truncate-split padding-bottom-xxsmall"
                    }, o)), l && H().createElement("div", {
                        className: "flex flex-col min-width-0"
                    }, l)), p && H().createElement("div", {
                        className: id("foundation-web-card-media-right relative self-stretch aspect-4-5", cB[v])
                    }, H().createElement("div", {
                        className: "absolute inset-[0px] flex"
                    }, p)), d && H().createElement("div", {
                        className: id("absolute top-[0px] right-[0px] flex items-start shrink-0", w)
                    }, d)), f && H().createElement("div", {
                        className: "flex width-full"
                    }, f))
                });
            cF.displayName = "Card";
            var cV = (0, B.createContext)(null),
                cG = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-medium"
                },
                cq = {
                    XSmall: "text-title-small",
                    Small: "text-title-medium",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                cz = {
                    XSmall: "text-body-small",
                    Small: "text-body-medium",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                };
            (0, B.forwardRef)(function(e, t) {
                var n = e.isContained,
                    r = e.size,
                    i = e.divider,
                    a = e.alignment,
                    o = e.title,
                    s = e.isTitleBold,
                    u = e.text,
                    c = e.isMultiline,
                    l = e.metadata,
                    d = e.description,
                    p = e.leading,
                    f = e.trailing,
                    h = e.onSelect,
                    m = e.className,
                    v = void 0 === l && void 0 === d && void 0 === a && void 0 === r;
                if ((void 0 !== u || void 0 !== c) && !v) throw Error('ListItem: Cannot use deprecated "text" or "isMultiline" props with "metadata", "description", "alignment", or "size".');
                var b = null != r ? r : "Large",
                    g = void 0 !== h,
                    y = g ? "button" : "div",
                    w = !!v && c,
                    E = "Top" === a ? "justify-start" : "justify-center";
                w && (E = "justify-start");
                var P = H().createElement(y, Y({
                        className: id("bg-none width-full flex gap-medium stroke-none foundation-web-list-item padding-y-none", n ? "padding-x-medium" : "padding-x-xlarge", "Full" === i && "foundation-web-list-item-bottom-divider", g && "relative clip group/interactable focus-visible:outline-focus disabled:outline-none", g && "cursor-pointer", m)
                    }, g && {
                        onClick: function() {
                            return h()
                        }
                    }), g && H().createElement(iv, null), p && H().createElement("div", {
                        className: id("flex flex-col padding-y-large", E)
                    }, p), H().createElement("div", {
                        className: "flex fill clip-x padding-y-large gap-x-medium relative "
                    }, H().createElement("div", {
                        className: id("flex flex-col fill clip-x justify-center", w && "gap-xsmall")
                    }, o && H().createElement("div", {
                        className: id("content-emphasis text-align-x-start", void 0 === s || s ? cq[b] : cz[b])
                    }, o), v && u && H().createElement("div", {
                        className: id("content-default text-align-x-start", cG[b], !c && "text-truncate-split text-no-wrap")
                    }, u), !v && l && H().createElement("div", {
                        className: id("content-default text-align-x-start text-truncate-split text-no-wrap", cG[b])
                    }, l), !v && d && H().createElement("div", {
                        className: id("content-default text-align-x-start padding-top-xsmall", cG[b])
                    }, d)), f && H().createElement("div", {
                        className: id("flex flex-col", E)
                    }, f), "Inset" === i && H().createElement("div", {
                        className: "foundation-web-list-item-inset-divider"
                    }))),
                    S = (0, B.useMemo)(function() {
                        return {
                            size: b
                        }
                    }, [b]);
                return H().createElement("li", {
                    ref: t,
                    style: {
                        listStyle: "none"
                    }
                }, H().createElement(cV.Provider, {
                    value: S
                }, P))
            }).displayName = "ListItem";
            var cY = (0, B.forwardRef)(function(e, t) {
                var n = eI([e, t]),
                    r = n[0],
                    i = n.slice(1),
                    a = r.children,
                    o = r.className,
                    s = r.as,
                    u = eC(r, ["children", "className", "as"]),
                    c = Z(i, 1)[0];
                return H().createElement(void 0 === s ? "ul" : s, Y({
                    ref: c,
                    className: id("foundation-web-list", o)
                }, u), a)
            });
            cY.displayName = "List";
            var cK = function(e) {
                    var t = e.title,
                        n = e.price,
                        r = e.strikethroughPrice,
                        i = e.benefits,
                        a = e.actionLabel,
                        o = e.isActionLoading,
                        s = e.onAction;
                    return (0, U.jsx)(cF, {
                        density: "Compact",
                        variant: "Emphasis",
                        children: (0, U.jsxs)("div", {
                            className: "gap-large flex flex-col",
                            children: [(0, U.jsxs)("div", {
                                className: "gap-large flex items-center justify-between",
                                children: [(0, U.jsx)("h3", {
                                    className: "text-label-large content-emphasis text-truncate-end margin-none",
                                    children: t
                                }), (0, U.jsxs)("div", {
                                    className: "gap-small flex shrink-0 items-center",
                                    children: [r && (0, U.jsx)("span", {
                                        className: "text-title-medium content-muted line-through text-no-wrap",
                                        children: r
                                    }), (0, U.jsx)("span", {
                                        className: "text-title-medium content-emphasis text-no-wrap",
                                        children: n
                                    })]
                                })]
                            }), (0, U.jsx)(cY, {
                                className: "gap-medium flex flex-col",
                                children: i.map(function(e) {
                                    var t = e.iconName,
                                        n = e.text;
                                    return (0, U.jsxs)("li", {
                                        className: "gap-medium medium:gap-large flex items-center",
                                        children: [(0, U.jsx)(ih, {
                                            name: t,
                                            size: "Medium"
                                        }), (0, U.jsx)("span", {
                                            className: "text-body-medium content-default",
                                            children: n
                                        })]
                                    }, n)
                                })
                            }), (0, U.jsx)(uI, {
                                className: "width-full",
                                isLoading: o,
                                size: "Medium",
                                variant: "Standard",
                                onClick: s,
                                children: a
                            })]
                        })
                    })
                },
                cW = function(e) {
                    var t = e.subscription,
                        n = sT("Feature.RobloxSubscription"),
                        r = tu(),
                        i = uD().systemFeedbackService,
                        a = t.subscriptionId,
                        o = uv({
                            subscriptionId: a,
                            enabled: void 0 !== a
                        }),
                        s = o.pendingPlanChange,
                        u = o.isLoading,
                        c = cd({
                            subscriptionId: a,
                            enabled: void 0 !== a
                        }).planChangeProducts,
                        l = (0, tR.useMutation)({
                            mutationFn: function(e) {
                                var t = e.subscriptionId,
                                    n = e.targetSubscriptionProductKey;
                                return tj(function() {
                                    return tU(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return [4, us.subscriptionsV2PrepareSubscriptionPlanChange({
                                                    subscriptionId: t,
                                                    prepareSubscriptionPlanChangeRequest: {
                                                        targetSubscriptionProductKey: n
                                                    }
                                                })];
                                            case 1:
                                                return [2, e.sent().planChangeId]
                                        }
                                    })
                                })()
                            }
                        }),
                        d = l.mutate,
                        p = l.isLoading,
                        f = l.variables,
                        h = cp(),
                        m = h.mutate,
                        v = h.isLoading,
                        b = Z((0, B.useState)(), 2),
                        g = b[0],
                        y = b[1],
                        w = Z((0, B.useState)(), 2),
                        E = w[0],
                        P = w[1],
                        S = c.filter(function(e) {
                            return !!e.localizedPriceDisplayString
                        });
                    if (void 0 === a || u || void 0 !== s || 0 === S.length) return null;
                    var x = r.dateTime(t.renewal, {
                            year: "numeric",
                            month: "short",
                            day: "numeric"
                        }),
                        T = function(e) {
                            var t, i, a, o = ug(e),
                                s = [];
                            if (o > 0) {
                                s.push({
                                    iconName: "icon-regular-roblox-plus",
                                    text: n("Description.Benefit.AllPlus.V2")
                                }, {
                                    iconName: "icon-regular-robux",
                                    text: n("Description.Benefit.RobuxAllowance", {
                                        amount: r.number(o)
                                    })
                                });
                                var u = e.localizedStrikethroughPriceDisplayString;
                                return u && s.push({
                                    iconName: "icon-regular-pig",
                                    text: n("Description.Benefit.BetterValue.V2", {
                                        oldAmount: u
                                    })
                                }), s
                            }
                            var c = (t = Math).max.apply(t, [0].concat(ec((null != (i = null == (a = e.productTypeDetails.robloxSubscriptionProductDetails) ? void 0 : a.featureConfig.virtualTransactionDiscounts) ? i : []).map(function(e) {
                                return e.discountPercent
                            }))));
                            return c > 0 && s.push({
                                iconName: "icon-regular-tag",
                                text: n("Description.Benefit.DiscountBuyRobux", {
                                    discountPercent: r.number(c / 100, {
                                        style: "percent",
                                        maximumFractionDigits: 0
                                    })
                                })
                            }), s.push({
                                iconName: "icon-regular-controller",
                                text: n("Description.Benefit.PrivateServersExpandedTitle")
                            }, {
                                iconName: "icon-regular-robux",
                                text: n("Description.Benefit.RobuxTransfers")
                            }, {
                                iconName: "icon-regular-paint-brush",
                                text: n("Description.Benefit.ProfileFrameAppTheme")
                            }), s
                        },
                        C = function() {
                            y(void 0), i.warning(n("Message.PlanChangeFailed"))
                        },
                        N = function(e) {
                            p || v || (P(e), d({
                                subscriptionId: a,
                                targetSubscriptionProductKey: e.productKey
                            }, {
                                onSuccess: y,
                                onError: C
                            }))
                        };
                    return (0, U.jsxs)("section", {
                        className: "gap-large margin-top-large flex flex-col [grid-column:1/3]",
                        children: [(0, U.jsx)("h2", {
                            className: "text-heading-small content-emphasis margin-none",
                            children: n("Heading.OtherPackages")
                        }), S.map(function(e) {
                            return (0, U.jsx)(cK, {
                                actionLabel: n("Action.PricePerMonth", {
                                    price: e.localizedPriceDisplayString,
                                    periodType: e.periodType
                                }),
                                benefits: T(e),
                                isActionLoading: p && (null == f ? void 0 : f.targetSubscriptionProductKey) === e.productKey,
                                price: e.localizedPriceDisplayString,
                                strikethroughPrice: e.localizedStrikethroughPriceDisplayString,
                                title: uy(e, n),
                                onAction: function() {
                                    N(e)
                                }
                            }, e.productKey.id)
                        }), (0, U.jsx)(cM, {
                            description: E ? function(e) {
                                var i = ug(e),
                                    a = uy(e, n),
                                    o = e.localizedPriceDisplayString;
                                if (0 === i) return n("Subtext.PlanChangeDialogNoRobux", {
                                    productName: a,
                                    price: o,
                                    date: x
                                });
                                var s = {
                                    productName: a,
                                    robuxAmount: r.number(i),
                                    price: o,
                                    date: x
                                };
                                return i > iQ(t) ? n("Subtext.PlanChangeDialog", s) : n("Subtext.PlanChangeDialogDowngrade", s)
                            }(E) : "",
                            isConfirming: v,
                            open: void 0 !== g,
                            onConfirm: function() {
                                p || v || void 0 === g || !E || m({
                                    subscriptionId: a,
                                    planChangeId: g,
                                    targetSubscriptionProductKey: E.productKey,
                                    targetProduct: E
                                }, {
                                    onSuccess: function() {
                                        y(void 0)
                                    },
                                    onError: C
                                })
                            },
                            onOpenChange: function(e) {
                                e || y(void 0)
                            }
                        })]
                    })
                },
                cX = ((T = {}).ERROR = "error", T.WARNING = "warning", T),
                cQ = function(e) {
                    var t = e.title,
                        n = e.body,
                        r = e.bannerType,
                        i = e.showDismiss,
                        a = e.onDismiss,
                        o = Z((0, B.useState)(""), 2),
                        s = o[0],
                        u = o[1];
                    return (0, B.useEffect)(function() {
                        switch (r) {
                            case "warning":
                                u("warning-banner");
                                break;
                            case "error":
                                u("error-banner")
                        }
                    }, [r]), (0, U.jsxs)("div", {
                        className: "banner-container ".concat(s),
                        children: [(0, U.jsx)("div", {
                            className: "icon-status-alert banner-icon"
                        }), (0, U.jsxs)("div", {
                            className: "message",
                            children: [(0, U.jsx)("span", {
                                className: "font-header-2 banner-title",
                                children: t
                            }), n]
                        }), i && (0, U.jsx)("button", {
                            type: "button",
                            className: "banner-close-button",
                            onClick: function() {
                                return a()
                            },
                            children: (0, U.jsx)("span", {
                                className: "icon-close banner-icon"
                            })
                        })]
                    })
                },
                cZ = function(e) {
                    var t = e.type,
                        n = e.onNotificationDismiss,
                        r = (0, tD.useTranslation)().translate,
                        i = Z((0, B.useState)(cX.WARNING), 2),
                        a = i[0],
                        o = i[1],
                        s = Z((0, B.useState)(""), 2),
                        u = s[0],
                        c = s[1];
                    return (0, B.useEffect)(function() {
                        switch (t) {
                            case iO.LOW_BALANCE_WARNING:
                                o(cX.WARNING), c(r("Banner.Header.LowBalanceWarning"));
                                break;
                            case iO.LOW_BALANCE_GRACE_PERIOD:
                                o(cX.ERROR), c(r("Banner.Header.InsufficientBalance"))
                        }
                    }, [r, t]), (0, U.jsx)(cQ, {
                        title: u,
                        body: (0, U.jsx)("span", {
                            className: "font-caption-header banner-body",
                            dangerouslySetInnerHTML: {
                                __html: r("Banner.Message.LowBalance", {
                                    redeemUrlStartTag: "<a href=".concat(uE, ' class="text-link" target="_blank">'),
                                    redeemUrlEndTag: "</a>",
                                    giftCardUrlStartTag: "<a href=".concat(uP, ' class="text-link" target="_blank">'),
                                    giftCardUrlEndTag: "</a>"
                                })
                            }
                        }),
                        bannerType: a,
                        showDismiss: !0,
                        onDismiss: n
                    })
                },
                cJ = function(e, t) {
                    return t
                },
                c$ = function(e) {
                    var t, n = e.subscription,
                        r = e.isPremium,
                        i = e.creditBalance,
                        a = e.subscriptionMetadata,
                        o = e.onStatusChange,
                        s = e.onNotificationDismiss,
                        u = e.onBack,
                        c = e.onEditPaymentMethodClick,
                        l = e.blackbirdProductInfo,
                        d = e.isFaeFreeTrial,
                        p = void 0 !== d && d,
                        f = (0, tD.useTranslation)().translate,
                        h = Z((0, B.useState)(null), 2),
                        m = h[0],
                        v = h[1],
                        b = Z((0, B.useState)(!1), 2),
                        g = b[0],
                        y = b[1],
                        w = Z((0, B.useState)(!1), 2),
                        E = w[0],
                        P = w[1],
                        S = !cJ(n, r) && n.productType === n2,
                        x = !cJ(n, r) && (n.productType === n1 || n.productType === n4),
                        T = !cJ(n, r) && n.productType === n4,
                        C = (0, B.useCallback)(function(e) {
                            if (e.preventDefault(), !cJ(n, r) && n.providerId) {
                                var t;
                                (t = n.providerId, tj(function() {
                                    var e, n, r;
                                    return tU(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                return i.trys.push([0, 2, , 3]), [4, tF.httpService.get({
                                                    url: "".concat(G.EnvironmentUrls.gamesApi, "/v1/games"),
                                                    withCredentials: !0
                                                }, {
                                                    universeIds: [t]
                                                })];
                                            case 1:
                                                return [2, null != (e = null == (r = i.sent().data.data) || null == (n = r[0]) ? void 0 : n.rootPlaceId) ? e : null];
                                            case 2:
                                                return i.sent(), [2, null];
                                            case 3:
                                                return [2]
                                        }
                                    })
                                })()).then(function(e) {
                                    e && (window.location.href = "/games/".concat(e))
                                }).catch(function() {})
                            }
                        }, [n, r]);
                    (0, B.useEffect)(function() {
                        var e;
                        v(iL(null != (e = n.showLowBalanceNotification) && e, n.renewal, n.expiration))
                    }, [n]), (0, B.useEffect)(function() {
                        if (n.cardInfo) {
                            var e = new Date(n.cardInfo.expYear, n.cardInfo.expMonth - 1),
                                t = new Date;
                            y(e < new Date(t.getFullYear(), t.getMonth() + 1))
                        }
                    }, [n]);
                    var N = cJ(n, r) ? iK(n) : n.subscriptionPeriod || rh.MONTH,
                        I = cJ(n, r) ? iW(n) : iZ(n, f),
                        k = cJ(n, r) && (n.purchasePlatform === rp.IOS_APP || n.purchasePlatform === rp.ANDROID_APP);
                    return (0, U.jsx)("div", {
                        children: (0, U.jsxs)("div", {
                            className: "subscription-details-container",
                            children: [(0, U.jsxs)("button", {
                                type: "button",
                                onClick: u,
                                className: "details-back-button btn-generic-back-sm",
                                children: [(0, U.jsx)("span", {
                                    className: "icon-back"
                                }), f("Action.Back")]
                            }), m && n.showLowBalanceNotification && (0, U.jsx)("div", {
                                className: "margin-bottom-medium",
                                style: {
                                    gridColumn: "1 / 2"
                                },
                                children: (0, U.jsx)(cZ, {
                                    type: m,
                                    onNotificationDismiss: function() {
                                        return s(cJ(n, r) ? "PRM-".concat(n.premiumFeatureId) : n.subscriptionTargetKey)
                                    }
                                })
                            }), !n.showLowBalanceNotification && n.cardInfo && n.paymentProvider === rb.STRIPE && g && (0, U.jsx)("div", {
                                className: "margin-bottom-medium",
                                style: {
                                    gridColumn: "1 / 2"
                                },
                                children: (0, U.jsx)(cQ, {
                                    title: f("Heading.PaymentMethodAboutToExpire"),
                                    body: (0, U.jsx)("span", {
                                        className: "font-caption-header banner-body",
                                        children: f("Description.UpdatePaymentMethodToAvoidCancellation")
                                    }),
                                    bannerType: cX.WARNING,
                                    showDismiss: !1,
                                    onDismiss: function() {
                                        return y(!1)
                                    }
                                })
                            }), S && !1, S && p && (0, U.jsx)("div", {
                                className: "margin-bottom-large",
                                style: {
                                    gridColumn: "1 / 2"
                                },
                                children: (0, U.jsx)(aP, {
                                    title: f("Header.FreeTrialBannerTitle"),
                                    body: f("Subtext.FreeTrialBanner", {
                                        date: n.expiration.toLocaleDateString(void 0, {
                                            day: "2-digit",
                                            month: "short",
                                            year: "numeric"
                                        })
                                    })
                                })
                            }), S && !cJ(n, r) && (0, U.jsx)(uw, {
                                className: "margin-bottom-small",
                                nextRenewalTimestampMs: n.renewal.getTime(),
                                style: {
                                    gridColumn: "1 / 3"
                                },
                                subscriptionId: n.subscriptionId
                            }), (0, U.jsxs)("div", {
                                className: "details-info",
                                children: [(0, U.jsx)("div", {
                                    className: iu()("detail-card-icon-container", {
                                        "detail-card-icon-container--blackbird": S,
                                        "detail-card-icon-container--robux": x
                                    }),
                                    children: cJ(n, r) ? (0, U.jsx)("span", {
                                        className: "premium-icon"
                                    }) : n.productType === n2 ? (0, U.jsx)(ih, {
                                        className: "!size-900",
                                        name: "icon-regular-roblox-plus"
                                    }) : n.productType === n1 || n.productType === n4 ? (0, U.jsx)(ih, {
                                        className: "!size-900",
                                        name: "icon-filled-robux"
                                    }) : (0, U.jsx)(il.Thumbnail2d, {
                                        targetId: null != (t = n.iconImageAssetId) ? t : 0,
                                        type: il.ThumbnailTypes.assetThumbnail,
                                        imgClassName: "detail-icon",
                                        containerClass: "thumbnail-detail-container",
                                        altName: n.name
                                    })
                                }), (0, U.jsx)("h2", {
                                    className: "detail-subscription-name",
                                    children: I
                                }), !cJ(n, r) && n.providerId ? (0, U.jsx)(tM.Link, {
                                    href: "/games/".concat(n.providerId),
                                    onClick: C,
                                    underline: "hover",
                                    className: "text-description",
                                    children: n.subscriptionProviderName
                                }) : (0, U.jsx)("span", {
                                    className: "detail-subscription-proider text-description",
                                    children: n.subscriptionProviderName
                                }), !cJ(n, r) && null != n.priceInRobux && n.priceInRobux > 0 ? (0, U.jsx)(iM, {
                                    priceInRobux: n.priceInRobux
                                }) : n.price && n.purchasePlatform !== rm.INTERNAL && (0, U.jsx)(iR, {
                                    price: n.price,
                                    period: N,
                                    periodCount: cJ(n, r) ? void 0 : n.periodCount,
                                    className: "subscription"
                                }), (0, U.jsxs)("div", {
                                    className: "subscription-billing-cycle-info",
                                    children: [(0, U.jsx)(i_, {
                                        expiration: n.expiration,
                                        renewal: n.renewal,
                                        productType: cJ(n, r) ? void 0 : n.productType
                                    }), iq(n.subscriptionOffers) && (0, U.jsx)(iD, {
                                        as: "button",
                                        isChecked: !1,
                                        size: "Small",
                                        text: f("Label.FreeTrial"),
                                        variant: "Standard"
                                    })]
                                }), !cJ(n, r) && !(null != n.priceInRobux && n.priceInRobux > 0) && n.purchasePlatform !== rm.INTERNAL && (0, U.jsx)(cc, {
                                    purchasePlatform: n.purchasePlatform,
                                    paymentProvider: n.paymentProvider,
                                    cardInfo: n.cardInfo,
                                    creditBalance: i,
                                    isPaymentProfileEditingAllowed: a.isSubscriptionPaymentProfileUpdatingEnabled,
                                    onEditClick: c
                                }), cJ(n, r) && n.paymentProfileId && (0, U.jsx)(cc, {
                                    purchasePlatform: n.purchasePlatform,
                                    paymentProvider: n.paymentProvider,
                                    cardInfo: n.cardInfo,
                                    creditBalance: i,
                                    isPaymentProfileEditingAllowed: a.isSubscriptionPaymentProfileUpdatingEnabled,
                                    onEditClick: c
                                }), k && (0, U.jsx)("p", {
                                    dangerouslySetInnerHTML: {
                                        __html: f("Message.Subscriptions.PremiumAppStoreCancel", {
                                            aTagStartWithHref: "<a href=",
                                            cancelHelpPagesLink: '"'.concat("https://help.roblox.com/hc/articles/360029312472", '"'),
                                            hrefEnd: ' class="text-link">',
                                            aTagEnd: "</a>"
                                        })
                                    }
                                })]
                            }), (0, U.jsx)("div", {
                                className: "margin-top-[16px] height-fit justify-self-start empty:hidden [grid-column:1/3]",
                                children: iV(n.renewal, n.expiration) ? !T && (0, U.jsx)(u9, {
                                    subscription: n,
                                    onResubscribe: function() {
                                        return o ? o(r, !1, n.subscriptionTargetKey) : void 0
                                    },
                                    isPremium: r,
                                    assumeEligible: E
                                }) : (0, U.jsx)(u8, {
                                    subscription: n,
                                    onCancel: function() {
                                        P(!0), o && o(r, !0, n.subscriptionTargetKey)
                                    },
                                    isPremium: r
                                })
                            }), (!S || l) && (0, U.jsxs)("div", {
                                className: "description-container",
                                children: [(0, U.jsx)("h3", {
                                    className: "detail-description-header",
                                    children: f(S ? "Label.Subscriptions.SubscriptionBenefits" : "Label.Subscriptions.SubscriptionDescription")
                                }), function() {
                                    if (cJ(n, r)) return (0, U.jsxs)("div", {
                                        className: "detail-description",
                                        children: [(0, U.jsx)("p", {
                                            children: f("Description.Subscriptions.Premium")
                                        }), (0, U.jsxs)("span", {
                                            className: "premium-benefit-container",
                                            children: [(0, U.jsx)("span", {
                                                className: "icon-menu-games-on"
                                            }), (0, U.jsx)("p", {
                                                children: f("Description.Subscriptions.PremiumBenefits")
                                            })]
                                        }), (0, U.jsxs)("span", {
                                            className: "premium-benefit-container",
                                            children: [(0, U.jsx)("span", {
                                                className: "icon-menu-trade"
                                            }), (0, U.jsx)("p", {
                                                children: f("Description.Subscriptions.Trade")
                                            })]
                                        }), n.robuxStipendAmount >= 1e3 && (0, U.jsxs)("span", {
                                            className: "premium-benefit-container",
                                            children: [(0, U.jsx)("span", {
                                                className: "icon-menu-creations"
                                            }), (0, U.jsx)("p", {
                                                children: f("Description.Subscriptions.MarketplaceSell")
                                            })]
                                        })]
                                    });
                                    switch (n.productType) {
                                        case n2:
                                            if (l) {
                                                var e = iG(n.subscriptionOffers);
                                                return (0, U.jsx)("div", {
                                                    className: "detail-description content-default",
                                                    children: (0, U.jsx)(t_.TranslationProvider, {
                                                        config: ["Feature.RobloxSubscription"],
                                                        children: (0, U.jsx)(ar, {
                                                            featureConfig: l.featureConfig,
                                                            periodType: l.periodType,
                                                            currencySubscriptionBenefit: n.currencySubscriptionBenefit,
                                                            freeTrialOffer: e
                                                        })
                                                    })
                                                })
                                            }
                                            return null;
                                        case n1:
                                            return (0, U.jsx)("p", {
                                                className: "detail-description",
                                                children: f("Description.Subscriptions.CurrencySubscription")
                                            });
                                        case n4:
                                            return (0, U.jsx)("p", {
                                                className: "detail-description",
                                                children: f("Description.Subscriptions.RobuxSubscription")
                                            });
                                        default:
                                            return (0, U.jsx)("p", {
                                                className: "detail-description",
                                                children: n.description
                                            })
                                    }
                                }()]
                            }), S && (0, U.jsx)(cW, {
                                subscription: n
                            })]
                        })
                    })
                },
                c0 = n(696),
                c1 = n(199),
                c2 = "Error.GenericError";
            z(j = {}, rv.INVALID, c2), z(j, rv.INVALID_INPUT, c2), z(j, rv.INVALID_PRODUCT, c2), z(j, rv.INVALID_SALE_LOCATION, c2), z(j, rv.PURCHASE_PLATFORM_NOT_SUPPORTED, c2), z(j, rv.RESTRICTED_USER, "Message.CannotPlayInExperience"), z(j, rv.SAVED_CC_REQUIRED, c2), z(j, rv.UNKNOWN, c2), z(j, rv.UNSUPPORTED_LOCALE, "Message.SubscriptionNotAvailableInCountry"), z(j, rv.USER_ALREADY_SUBSCRIBED, c2), z(j, rv.USER_HAS_SPEND_LIMIT_SET, "Message.MonthlySpendRestrictions.SubscriptionUnavailable"), z(j, rv.EXCEED_PARENTAL_SPEND_LIMIT, "Message.MonthlySpendRestrictionsMonthlyLimitExceed"), z(j, rv.VPC_PENDING_APPROVAL, c2), z(j, rv.VPC_REQUIRED, "Message.ParentPermissionVPC");
            var c4 = function(e) {
                    var t = e.children,
                        n = Z((0, B.useState)(null), 2),
                        r = n[0],
                        i = n[1],
                        a = Z((0, B.useState)(""), 2),
                        o = a[0],
                        s = a[1],
                        u = uD().systemFeedbackService,
                        c = (0, tD.useTranslation)().translate;
                    return ((0, B.useEffect)(function() {
                        tj(function() {
                            var e;
                            return tU(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return t.trys.push([0, 3, , 4]), e = G.EnvironmentUrls.websiteUrl.includes("sitetest1") ? "pk_test_51LNM0XG5RADBkfjhYJlpADA2ArzWIh7gTWTodYNbpEzSiT55dul3VJhaBIVHL0CNyO0gECOz1vPnWArAkjwQ8NBO00Cdf2PxED" : G.EnvironmentUrls.websiteUrl.includes("sitetest3") ? "pk_test_51LNOeQHDRNiW7vlLcKH8TGCpJ7zhaidLdSegE22GCuvQbVUX2xDiGJY6WYaldYyo6qgVxmy1SnSVpSdaqyjfqclU00NQwWntIe" : "pk_live_51LKpO9C8tJWGhK4HEHtny9Dg7xXiQJ1i349cq6KBDusbl8bRHO7QmCKKhX18LPjSirMNTvj3tesq6mhIQuPioeAd0062ZCgoF3", [4, (0, c0.loadStripe)(e)];
                                    case 1:
                                        return i(t.sent()), [4, tj(function() {
                                            var e, t, n, r;
                                            return tU(this, function(i) {
                                                switch (i.label) {
                                                    case 0:
                                                        return [4, tF.httpService.post(rE.url.getPaymentProfileSetupUrlConfig(), {
                                                            paymentProvider: "Stripe"
                                                        })];
                                                    case 1:
                                                        return [2, null != (e = null == (r = i.sent()) || null == (n = r.data) || null == (t = n.providerPayload) ? void 0 : t.clientSecret) ? e : ""]
                                                }
                                            })
                                        })()];
                                    case 2:
                                        return s(t.sent()), [3, 4];
                                    case 3:
                                        return t.sent(), u.warning(c(c2)), [3, 4];
                                    case 4:
                                        return [2]
                                }
                            })
                        })()
                    }, [u, c]), r && o) ? (0, U.jsx)(c1.Elements, {
                        stripe: r && o ? r : null,
                        options: r && o ? {
                            clientSecret: o,
                            appearance: {
                                theme: document.body.classList.contains("dark-theme") ? "night" : "stripe",
                                labels: "above",
                                rules: {
                                    ".Input": {
                                        backgroundColor: document.body.classList.contains("dark-theme") ? "black" : "white"
                                    }
                                }
                            }
                        } : void 0,
                        children: t
                    }, o) : (0, U.jsx)(B.Fragment, {})
                },
                c3 = function(e) {
                    var t = e.onFormStatusChange,
                        n = e.showEmail,
                        r = e.showDisclosure,
                        i = e.headerText,
                        a = Z((0, B.useState)(!1), 2),
                        o = a[0],
                        s = a[1],
                        u = (0, tD.useTranslation)().translate,
                        c = (0, c1.useElements)(),
                        l = (0, B.useRef)(null),
                        d = (0, B.useRef)(null),
                        p = Z((0, B.useState)(""), 2),
                        f = p[0],
                        h = p[1],
                        m = Z((0, B.useState)(!1), 2),
                        v = m[0],
                        b = m[1],
                        g = Z((0, B.useState)(!1), 2),
                        y = g[0],
                        w = g[1],
                        E = {
                            __html: u("Message.StripeAddPaymentMethodDisclosure", {
                                stripeTermsOfUseLinkStart: '<a href="https://stripe.com/legal/end-users" class="text-link" target="_blank">',
                                stripeTermsOfUseLinkEnd: "</a>",
                                stripePrivacyPolicyLinkStart: '<a href=\'https://stripe.com/privacy\' class="text-link" target="_blank">',
                                stripePrivacyPolicyLinkEnd: "</a>"
                            })
                        },
                        P = (0, B.useCallback)(function(e) {
                            var t = e.target.value.trim().replace(/\s/g, ""),
                                n = new RegExp(/^\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$/);
                            s("" !== t && null === n.exec(t)), h(t)
                        }, [h]);
                    return (0, B.useEffect)(function() {
                        if (!l.current && (l.current = null == c ? void 0 : c.getElement("payment"), l.current)) {
                            var e;
                            l.current.on("ready", function() {
                                var e;
                                null == (e = l.current) || e.clear()
                            }), null == (e = l.current) || e.on("change", function(e) {
                                b(e.complete)
                            })
                        }!d.current && (d.current = null == c ? void 0 : c.getElement("address"), d.current && (d.current.on("ready", function() {
                            var e;
                            null == (e = d.current) || e.clear()
                        }), d.current.on("change", function(e) {
                            w(e.complete)
                        })))
                    }, [c]), (0, B.useEffect)(function() {
                        t(v && y && !o && (!n || "" !== f))
                    }, [v, y, f, o, t, n]), (0, U.jsxs)("div", {
                        children: [i && (0, U.jsx)("div", {
                            className: "font-header-2 text-emphasis stripe-header",
                            children: i
                        }), (0, U.jsx)(c1.PaymentElement, {
                            options: {
                                wallets: {
                                    applePay: "never",
                                    googlePay: "never"
                                }
                            }
                        }), n && (0, U.jsxs)(B.Fragment, {
                            children: [(0, U.jsx)("div", {
                                className: "font-header-2 text-emphasis stripe-header billing-email-header",
                                children: u("Heading.BillingEmail")
                            }), (0, U.jsx)("div", {
                                className: "form-group form-has-feedback ".concat(o ? "form-has-error" : ""),
                                children: (0, U.jsx)("input", {
                                    className: "form-control input-field billing-email-input",
                                    type: "email",
                                    name: "email",
                                    value: f,
                                    onChange: function(e) {
                                        return P(e)
                                    }
                                })
                            }), (0, U.jsx)("div", {
                                className: "form-group form-has-feedback",
                                children: (0, U.jsx)("div", {
                                    className: "form-control-label small text email-label",
                                    children: u("Message.StripeEmailInputSubText")
                                })
                            })]
                        }), (0, U.jsx)("div", {
                            className: "font-header-2 text-emphasis stripe-header",
                            children: u("Heading.BillingAddress")
                        }), (0, U.jsx)(c1.AddressElement, {
                            options: {
                                mode: "billing"
                            }
                        }), r && (0, U.jsx)("div", {
                            className: "form-control-label small text stripe-form-disclosure",
                            dangerouslySetInnerHTML: E
                        })]
                    })
                };

            function c5(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function c6(e, t) {
                var n = "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                if (!n) {
                    if (Array.isArray(e) || (n = function(e) {
                            if (e) {
                                if ("string" == typeof e) return c5(e, void 0);
                                var t = ({}).toString.call(e).slice(8, -1);
                                return "Object" === t && e.constructor && (t = e.constructor.name), "Map" === t || "Set" === t ? Array.from(e) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? c5(e, void 0) : void 0
                            }
                        }(e)) || t && e && "number" == typeof e.length) {
                        n && (e = n);
                        var r = 0,
                            i = function() {};
                        return {
                            s: i,
                            n: function() {
                                return r >= e.length ? {
                                    done: !0
                                } : {
                                    done: !1,
                                    value: e[r++]
                                }
                            },
                            e: function(e) {
                                throw e
                            },
                            f: i
                        }
                    }
                    throw TypeError("Invalid attempt to iterate non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }
                var a, o = !0,
                    s = !1;
                return {
                    s: function() {
                        n = n.call(e)
                    },
                    n: function() {
                        var e = n.next();
                        return o = e.done, e
                    },
                    e: function(e) {
                        s = !0, a = e
                    },
                    f: function() {
                        try {
                            o || null == n.return || n.return()
                        } finally {
                            if (s) throw a
                        }
                    }
                }
            }

            function c7(e) {
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function c8(e, t) {
                return (c8 = Object.setPrototypeOf ? Object.setPrototypeOf.bind() : function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function c9(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), Object.defineProperty(e, "prototype", {
                    writable: !1
                }), t && c8(e, t)
            }

            function le(e) {
                return (le = Object.setPrototypeOf ? Object.getPrototypeOf.bind() : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function lt() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (lt = function() {
                    return !!e
                })()
            }

            function ln(e) {
                var t = lt();
                return function() {
                    var n, r = le(e);
                    n = t ? Reflect.construct(r, arguments, le(this).constructor) : r.apply(this, arguments);
                    if (n && ("object" == sC(n) || "function" == typeof n)) return n;
                    if (void 0 !== n) throw TypeError("Derived constructors may only return object or undefined");
                    return c7(this)
                }
            }

            function lr(e, t) {
                if (!er(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function li(e) {
                var t = function(e, t) {
                    if ("object" != sC(e) || !e) return e;
                    var n = e[Symbol.toPrimitive];
                    if (void 0 !== n) {
                        var r = n.call(e, t || "default");
                        if ("object" != sC(r)) return r;
                        throw TypeError("@@toPrimitive must return a primitive value.")
                    }
                    return ("string" === t ? String : Number)(e)
                }(e, "string");
                return "symbol" == sC(t) ? t : t + ""
            }

            function la(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, li(r.key), r)
                }
            }

            function lo(e, t, n) {
                return t && la(e.prototype, t), n && la(e, n), Object.defineProperty(e, "prototype", {
                    writable: !1
                }), e
            }

            function ls(e, t, n) {
                return (t = li(t)) in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }
            c3.defaultProps = {
                headerText: ""
            };
            var lu = function() {
                    function e() {
                        lr(this, e), ls(this, "priority", void 0), ls(this, "subPriority", 0)
                    }
                    return lo(e, [{
                        key: "validate",
                        value: function(e, t) {
                            return !0
                        }
                    }]), e
                }(),
                lc = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n(e, r, i, a, o) {
                        var s;
                        return lr(this, n), (s = t.call(this)).value = e, s.validateValue = r, s.setValue = i, s.priority = a, o && (s.subPriority = o), s
                    }
                    return lo(n, [{
                        key: "validate",
                        value: function(e, t) {
                            return this.validateValue(e, this.value, t)
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return this.setValue(e, t, this.value, n)
                        }
                    }]), n
                }(lu),
                ll = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 10), ls(c7(e), "subPriority", -1), e
                    }
                    return lo(n, [{
                        key: "set",
                        value: function(e, t) {
                            if (t.timestampIsSet) return e;
                            var n = new Date(0);
                            return n.setFullYear(e.getUTCFullYear(), e.getUTCMonth(), e.getUTCDate()), n.setHours(e.getUTCHours(), e.getUTCMinutes(), e.getUTCSeconds(), e.getUTCMilliseconds()), n
                        }
                    }]), n
                }(lu),
                ld = function() {
                    function e() {
                        lr(this, e), ls(this, "incompatibleTokens", void 0), ls(this, "priority", void 0), ls(this, "subPriority", void 0)
                    }
                    return lo(e, [{
                        key: "run",
                        value: function(e, t, n, r) {
                            var i = this.parse(e, t, n, r);
                            return i ? {
                                setter: new lc(i.value, this.validate, this.set, this.priority, this.subPriority),
                                rest: i.rest
                            } : null
                        }
                    }, {
                        key: "validate",
                        value: function(e, t, n) {
                            return !0
                        }
                    }]), e
                }(),
                lp = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 140), ls(c7(e), "incompatibleTokens", ["R", "u", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "G":
                                case "GG":
                                case "GGG":
                                    return n.era(e, {
                                        width: "abbreviated"
                                    }) || n.era(e, {
                                        width: "narrow"
                                    });
                                case "GGGGG":
                                    return n.era(e, {
                                        width: "narrow"
                                    });
                                default:
                                    return n.era(e, {
                                        width: "wide"
                                    }) || n.era(e, {
                                        width: "abbreviated"
                                    }) || n.era(e, {
                                        width: "narrow"
                                    })
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return t.era = n, e.setUTCFullYear(n, 0, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                lf = /^(1[0-2]|0?\d)/,
                lh = /^(3[0-1]|[0-2]?\d)/,
                lm = /^(36[0-6]|3[0-5]\d|[0-2]?\d?\d)/,
                lv = /^(5[0-3]|[0-4]?\d)/,
                lb = /^(2[0-3]|[0-1]?\d)/,
                lg = /^(2[0-4]|[0-1]?\d)/,
                ly = /^(1[0-1]|0?\d)/,
                lw = /^(1[0-2]|0?\d)/,
                lE = /^[0-5]?\d/,
                lP = /^[0-5]?\d/,
                lS = /^\d/,
                lx = /^\d{1,2}/,
                lT = /^\d{1,3}/,
                lC = /^\d{1,4}/,
                lN = /^-?\d+/,
                lI = /^-?\d/,
                lk = /^-?\d{1,2}/,
                lD = /^-?\d{1,3}/,
                lA = /^-?\d{1,4}/,
                lR = /^([+-])(\d{2})(\d{2})?|Z/,
                lM = /^([+-])(\d{2})(\d{2})|Z/,
                l_ = /^([+-])(\d{2})(\d{2})((\d{2}))?|Z/,
                lO = /^([+-])(\d{2}):(\d{2})|Z/,
                lL = /^([+-])(\d{2}):(\d{2})(:(\d{2}))?|Z/;

            function lj(e, t) {
                return e ? {
                    value: t(e.value),
                    rest: e.rest
                } : e
            }

            function lU(e, t) {
                var n = t.match(e);
                return n ? {
                    value: parseInt(n[0], 10),
                    rest: t.slice(n[0].length)
                } : null
            }

            function lB(e, t) {
                var n = t.match(e);
                return n ? "Z" === n[0] ? {
                    value: 0,
                    rest: t.slice(1)
                } : {
                    value: ("+" === n[1] ? 1 : -1) * ((n[2] ? parseInt(n[2], 10) : 0) * 36e5 + (n[3] ? parseInt(n[3], 10) : 0) * 6e4 + (n[5] ? parseInt(n[5], 10) : 0) * 1e3),
                    rest: t.slice(n[0].length)
                } : null
            }

            function lH(e, t) {
                switch (e) {
                    case 1:
                        return lU(lS, t);
                    case 2:
                        return lU(lx, t);
                    case 3:
                        return lU(lT, t);
                    case 4:
                        return lU(lC, t);
                    default:
                        return lU(RegExp("^\\d{1," + e + "}"), t)
                }
            }

            function lF(e, t) {
                switch (e) {
                    case 1:
                        return lU(lI, t);
                    case 2:
                        return lU(lk, t);
                    case 3:
                        return lU(lD, t);
                    case 4:
                        return lU(lA, t);
                    default:
                        return lU(RegExp("^-?\\d{1," + e + "}"), t)
                }
            }

            function lV(e) {
                switch (e) {
                    case "morning":
                        return 4;
                    case "evening":
                        return 17;
                    case "pm":
                    case "noon":
                    case "afternoon":
                        return 12;
                    default:
                        return 0
                }
            }

            function lG(e, t) {
                var n, r = t > 0,
                    i = r ? t : 1 - t;
                if (i <= 50) n = e || 100;
                else {
                    var a = i + 50;
                    n = e + 100 * Math.floor(a / 100) - 100 * (e >= a % 100)
                }
                return r ? n : 1 - n
            }

            function lq(e) {
                return e % 400 == 0 || e % 4 == 0 && e % 100 != 0
            }
            var lz = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 130), ls(c7(e), "incompatibleTokens", ["Y", "R", "u", "w", "I", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            var r = function(e) {
                                return {
                                    year: e,
                                    isTwoDigitYear: "yy" === t
                                }
                            };
                            switch (t) {
                                case "y":
                                    return lj(lH(4, e), r);
                                case "yo":
                                    return lj(n.ordinalNumber(e, {
                                        unit: "year"
                                    }), r);
                                default:
                                    return lj(lH(t.length, e), r)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t.isTwoDigitYear || t.year > 0
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            var r = e.getUTCFullYear();
                            if (n.isTwoDigitYear) {
                                var i = lG(n.year, r);
                                return e.setUTCFullYear(i, 0, 1), e.setUTCHours(0, 0, 0, 0), e
                            }
                            var a = "era" in t && 1 !== t.era ? 1 - n.year : n.year;
                            return e.setUTCFullYear(a, 0, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                lY = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 130), ls(c7(e), "incompatibleTokens", ["y", "R", "u", "Q", "q", "M", "L", "I", "d", "D", "i", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            var r = function(e) {
                                return {
                                    year: e,
                                    isTwoDigitYear: "YY" === t
                                }
                            };
                            switch (t) {
                                case "Y":
                                    return lj(lH(4, e), r);
                                case "Yo":
                                    return lj(n.ordinalNumber(e, {
                                        unit: "year"
                                    }), r);
                                default:
                                    return lj(lH(t.length, e), r)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t.isTwoDigitYear || t.year > 0
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n, r) {
                            var i = sL(e, r);
                            if (n.isTwoDigitYear) {
                                var a = lG(n.year, i);
                                return e.setUTCFullYear(a, 0, r.firstWeekContainsDate), e.setUTCHours(0, 0, 0, 0), sO(e, r)
                            }
                            var o = "era" in t && 1 !== t.era ? 1 - n.year : n.year;
                            return e.setUTCFullYear(o, 0, r.firstWeekContainsDate), e.setUTCHours(0, 0, 0, 0), sO(e, r)
                        }
                    }]), n
                }(ld),
                lK = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 130), ls(c7(e), "incompatibleTokens", ["G", "y", "Y", "u", "Q", "q", "M", "L", "w", "d", "D", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t) {
                            return "R" === t ? lF(4, e) : lF(t.length, e)
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            var r = new Date(0);
                            return r.setUTCFullYear(n, 0, 4), r.setUTCHours(0, 0, 0, 0), sA(r)
                        }
                    }]), n
                }(ld),
                lW = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 130), ls(c7(e), "incompatibleTokens", ["G", "y", "Y", "R", "w", "I", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t) {
                            return "u" === t ? lF(4, e) : lF(t.length, e)
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCFullYear(n, 0, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                lX = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 120), ls(c7(e), "incompatibleTokens", ["Y", "R", "q", "M", "L", "w", "I", "d", "D", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "Q":
                                case "QQ":
                                    return lH(t.length, e);
                                case "Qo":
                                    return n.ordinalNumber(e, {
                                        unit: "quarter"
                                    });
                                case "QQQ":
                                    return n.quarter(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.quarter(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "QQQQQ":
                                    return n.quarter(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.quarter(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.quarter(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.quarter(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 4
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMonth((n - 1) * 3, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                lQ = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 120), ls(c7(e), "incompatibleTokens", ["Y", "R", "Q", "M", "L", "w", "I", "d", "D", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "q":
                                case "qq":
                                    return lH(t.length, e);
                                case "qo":
                                    return n.ordinalNumber(e, {
                                        unit: "quarter"
                                    });
                                case "qqq":
                                    return n.quarter(e, {
                                        width: "abbreviated",
                                        context: "standalone"
                                    }) || n.quarter(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                case "qqqqq":
                                    return n.quarter(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                default:
                                    return n.quarter(e, {
                                        width: "wide",
                                        context: "standalone"
                                    }) || n.quarter(e, {
                                        width: "abbreviated",
                                        context: "standalone"
                                    }) || n.quarter(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 4
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMonth((n - 1) * 3, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                lZ = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "incompatibleTokens", ["Y", "R", "q", "Q", "L", "w", "I", "D", "i", "e", "c", "t", "T"]), ls(c7(e), "priority", 110), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            var r = function(e) {
                                return e - 1
                            };
                            switch (t) {
                                case "M":
                                    return lj(lU(lf, e), r);
                                case "MM":
                                    return lj(lH(2, e), r);
                                case "Mo":
                                    return lj(n.ordinalNumber(e, {
                                        unit: "month"
                                    }), r);
                                case "MMM":
                                    return n.month(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.month(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "MMMMM":
                                    return n.month(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.month(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.month(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.month(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 11
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMonth(n, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                lJ = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 110), ls(c7(e), "incompatibleTokens", ["Y", "R", "q", "Q", "M", "w", "I", "D", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            var r = function(e) {
                                return e - 1
                            };
                            switch (t) {
                                case "L":
                                    return lj(lU(lf, e), r);
                                case "LL":
                                    return lj(lH(2, e), r);
                                case "Lo":
                                    return lj(n.ordinalNumber(e, {
                                        unit: "month"
                                    }), r);
                                case "LLL":
                                    return n.month(e, {
                                        width: "abbreviated",
                                        context: "standalone"
                                    }) || n.month(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                case "LLLLL":
                                    return n.month(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                default:
                                    return n.month(e, {
                                        width: "wide",
                                        context: "standalone"
                                    }) || n.month(e, {
                                        width: "abbreviated",
                                        context: "standalone"
                                    }) || n.month(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 11
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMonth(n, 1), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                l$ = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 100), ls(c7(e), "incompatibleTokens", ["y", "R", "u", "q", "Q", "M", "L", "I", "d", "D", "i", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "w":
                                    return lU(lv, e);
                                case "wo":
                                    return n.ordinalNumber(e, {
                                        unit: "week"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 53
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n, r) {
                            return sO(function(e, t, n) {
                                sN(2, arguments);
                                var r = sI(e),
                                    i = sk(t),
                                    a = sj(r, n) - i;
                                return r.setUTCDate(r.getUTCDate() - 7 * a), r
                            }(e, n, r), r)
                        }
                    }]), n
                }(ld),
                l0 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 100), ls(c7(e), "incompatibleTokens", ["y", "Y", "u", "q", "Q", "M", "L", "w", "d", "D", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "I":
                                    return lU(lv, e);
                                case "Io":
                                    return n.ordinalNumber(e, {
                                        unit: "week"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 53
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return sA(function(e, t) {
                                sN(2, arguments);
                                var n = sI(e),
                                    r = sk(t),
                                    i = sM(n) - r;
                                return n.setUTCDate(n.getUTCDate() - 7 * i), n
                            }(e, n))
                        }
                    }]), n
                }(ld),
                l1 = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31],
                l2 = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31],
                l4 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 90), ls(c7(e), "subPriority", 1), ls(c7(e), "incompatibleTokens", ["Y", "R", "q", "Q", "w", "I", "D", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "d":
                                    return lU(lh, e);
                                case "do":
                                    return n.ordinalNumber(e, {
                                        unit: "date"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            var n = lq(e.getUTCFullYear()),
                                r = e.getUTCMonth();
                            return n ? t >= 1 && t <= l2[r] : t >= 1 && t <= l1[r]
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCDate(n), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                l3 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 90), ls(c7(e), "subpriority", 1), ls(c7(e), "incompatibleTokens", ["Y", "R", "q", "Q", "M", "L", "w", "I", "d", "E", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "D":
                                case "DD":
                                    return lU(lm, e);
                                case "Do":
                                    return n.ordinalNumber(e, {
                                        unit: "date"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return lq(e.getUTCFullYear()) ? t >= 1 && t <= 366 : t >= 1 && t <= 365
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMonth(0, n), e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld);

            function l5(e, t, n) {
                sN(2, arguments);
                var r, i, a, o, s, u, c, l, d = sk(null != (r = null != (i = null != (a = null != (o = null == n ? void 0 : n.weekStartsOn) ? o : null == n || null == (s = n.locale) || null == (u = s.options) ? void 0 : u.weekStartsOn) ? a : s_.weekStartsOn) ? i : null == (c = s_.locale) || null == (l = c.options) ? void 0 : l.weekStartsOn) ? r : 0);
                if (!(d >= 0 && d <= 6)) throw RangeError("weekStartsOn must be between 0 and 6 inclusively");
                var p = sI(e),
                    f = sk(t),
                    h = 7 * ((f % 7 + 7) % 7 < d) + f - p.getUTCDay();
                return p.setUTCDate(p.getUTCDate() + h), p
            }
            var l6 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 90), ls(c7(e), "incompatibleTokens", ["D", "i", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "E":
                                case "EE":
                                case "EEE":
                                    return n.day(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "EEEEE":
                                    return n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "EEEEEE":
                                    return n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.day(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 6
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n, r) {
                            return (e = l5(e, n, r)).setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                l7 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 90), ls(c7(e), "incompatibleTokens", ["y", "R", "u", "q", "Q", "M", "L", "I", "d", "D", "E", "i", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n, r) {
                            var i = function(e) {
                                var t = 7 * Math.floor((e - 1) / 7);
                                return (e + r.weekStartsOn + 6) % 7 + t
                            };
                            switch (t) {
                                case "e":
                                case "ee":
                                    return lj(lH(t.length, e), i);
                                case "eo":
                                    return lj(n.ordinalNumber(e, {
                                        unit: "day"
                                    }), i);
                                case "eee":
                                    return n.day(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "eeeee":
                                    return n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "eeeeee":
                                    return n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.day(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 6
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n, r) {
                            return (e = l5(e, n, r)).setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                l8 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 90), ls(c7(e), "incompatibleTokens", ["y", "R", "u", "q", "Q", "M", "L", "I", "d", "D", "E", "i", "e", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n, r) {
                            var i = function(e) {
                                var t = 7 * Math.floor((e - 1) / 7);
                                return (e + r.weekStartsOn + 6) % 7 + t
                            };
                            switch (t) {
                                case "c":
                                case "cc":
                                    return lj(lH(t.length, e), i);
                                case "co":
                                    return lj(n.ordinalNumber(e, {
                                        unit: "day"
                                    }), i);
                                case "ccc":
                                    return n.day(e, {
                                        width: "abbreviated",
                                        context: "standalone"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "standalone"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                case "ccccc":
                                    return n.day(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                case "cccccc":
                                    return n.day(e, {
                                        width: "short",
                                        context: "standalone"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    });
                                default:
                                    return n.day(e, {
                                        width: "wide",
                                        context: "standalone"
                                    }) || n.day(e, {
                                        width: "abbreviated",
                                        context: "standalone"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "standalone"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "standalone"
                                    })
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 6
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n, r) {
                            return (e = l5(e, n, r)).setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                l9 = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 90), ls(c7(e), "incompatibleTokens", ["y", "Y", "u", "q", "Q", "M", "L", "w", "d", "D", "E", "e", "c", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            var r = function(e) {
                                return 0 === e ? 7 : e
                            };
                            switch (t) {
                                case "i":
                                case "ii":
                                    return lH(t.length, e);
                                case "io":
                                    return n.ordinalNumber(e, {
                                        unit: "day"
                                    });
                                case "iii":
                                    return lj(n.day(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    }), r);
                                case "iiiii":
                                    return lj(n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    }), r);
                                case "iiiiii":
                                    return lj(n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    }), r);
                                default:
                                    return lj(n.day(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "short",
                                        context: "formatting"
                                    }) || n.day(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    }), r)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 7
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return (e = function(e, t) {
                                sN(2, arguments);
                                var n = sk(t);
                                n % 7 == 0 && (n -= 7);
                                var r = sI(e),
                                    i = 7 * ((n % 7 + 7) % 7 < 1) + n - r.getUTCDay();
                                return r.setUTCDate(r.getUTCDate() + i), r
                            }(e, n)).setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                de = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 80), ls(c7(e), "incompatibleTokens", ["b", "B", "H", "k", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "a":
                                case "aa":
                                case "aaa":
                                    return n.dayPeriod(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "aaaaa":
                                    return n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.dayPeriod(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCHours(lV(n), 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                dt = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 80), ls(c7(e), "incompatibleTokens", ["a", "B", "H", "k", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "b":
                                case "bb":
                                case "bbb":
                                    return n.dayPeriod(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "bbbbb":
                                    return n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.dayPeriod(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCHours(lV(n), 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                dn = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 80), ls(c7(e), "incompatibleTokens", ["a", "b", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "B":
                                case "BB":
                                case "BBB":
                                    return n.dayPeriod(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                case "BBBBB":
                                    return n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    });
                                default:
                                    return n.dayPeriod(e, {
                                        width: "wide",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "abbreviated",
                                        context: "formatting"
                                    }) || n.dayPeriod(e, {
                                        width: "narrow",
                                        context: "formatting"
                                    })
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCHours(lV(n), 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                dr = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 70), ls(c7(e), "incompatibleTokens", ["H", "K", "k", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "h":
                                    return lU(lw, e);
                                case "ho":
                                    return n.ordinalNumber(e, {
                                        unit: "hour"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 12
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            var r = e.getUTCHours() >= 12;
                            return r && n < 12 ? e.setUTCHours(n + 12, 0, 0, 0) : r || 12 !== n ? e.setUTCHours(n, 0, 0, 0) : e.setUTCHours(0, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                di = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 70), ls(c7(e), "incompatibleTokens", ["a", "b", "h", "K", "k", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "H":
                                    return lU(lb, e);
                                case "Ho":
                                    return n.ordinalNumber(e, {
                                        unit: "hour"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 23
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCHours(n, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                da = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 70), ls(c7(e), "incompatibleTokens", ["h", "H", "k", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "K":
                                    return lU(ly, e);
                                case "Ko":
                                    return n.ordinalNumber(e, {
                                        unit: "hour"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 11
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.getUTCHours() >= 12 && n < 12 ? e.setUTCHours(n + 12, 0, 0, 0) : e.setUTCHours(n, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                ds = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 70), ls(c7(e), "incompatibleTokens", ["a", "b", "h", "H", "K", "t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "k":
                                    return lU(lg, e);
                                case "ko":
                                    return n.ordinalNumber(e, {
                                        unit: "hour"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 1 && t <= 24
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCHours(n <= 24 ? n % 24 : n, 0, 0, 0), e
                        }
                    }]), n
                }(ld),
                du = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 60), ls(c7(e), "incompatibleTokens", ["t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "m":
                                    return lU(lE, e);
                                case "mo":
                                    return n.ordinalNumber(e, {
                                        unit: "minute"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 59
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMinutes(n, 0, 0), e
                        }
                    }]), n
                }(ld),
                dc = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 50), ls(c7(e), "incompatibleTokens", ["t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t, n) {
                            switch (t) {
                                case "s":
                                    return lU(lP, e);
                                case "so":
                                    return n.ordinalNumber(e, {
                                        unit: "second"
                                    });
                                default:
                                    return lH(t.length, e)
                            }
                        }
                    }, {
                        key: "validate",
                        value: function(e, t) {
                            return t >= 0 && t <= 59
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCSeconds(n, 0), e
                        }
                    }]), n
                }(ld),
                dl = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 30), ls(c7(e), "incompatibleTokens", ["t", "T"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t) {
                            return lj(lH(t.length, e), function(e) {
                                return Math.floor(e * Math.pow(10, -t.length + 3))
                            })
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return e.setUTCMilliseconds(n), e
                        }
                    }]), n
                }(ld),
                dd = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 10), ls(c7(e), "incompatibleTokens", ["t", "T", "x"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t) {
                            switch (t) {
                                case "X":
                                    return lB(lR, e);
                                case "XX":
                                    return lB(lM, e);
                                case "XXXX":
                                    return lB(l_, e);
                                case "XXXXX":
                                    return lB(lL, e);
                                default:
                                    return lB(lO, e)
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return t.timestampIsSet ? e : new Date(e.getTime() - n)
                        }
                    }]), n
                }(ld),
                dp = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 10), ls(c7(e), "incompatibleTokens", ["t", "T", "X"]), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e, t) {
                            switch (t) {
                                case "x":
                                    return lB(lR, e);
                                case "xx":
                                    return lB(lM, e);
                                case "xxxx":
                                    return lB(l_, e);
                                case "xxxxx":
                                    return lB(lL, e);
                                default:
                                    return lB(lO, e)
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return t.timestampIsSet ? e : new Date(e.getTime() - n)
                        }
                    }]), n
                }(ld),
                df = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 40), ls(c7(e), "incompatibleTokens", "*"), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e) {
                            return lU(lN, e)
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return [new Date(1e3 * n), {
                                timestampIsSet: !0
                            }]
                        }
                    }]), n
                }(ld),
                dh = function(e) {
                    c9(n, e);
                    var t = ln(n);

                    function n() {
                        var e;
                        lr(this, n);
                        for (var r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return ls(c7(e = t.call.apply(t, [this].concat(i))), "priority", 20), ls(c7(e), "incompatibleTokens", "*"), e
                    }
                    return lo(n, [{
                        key: "parse",
                        value: function(e) {
                            return lU(lN, e)
                        }
                    }, {
                        key: "set",
                        value: function(e, t, n) {
                            return [new Date(n), {
                                timestampIsSet: !0
                            }]
                        }
                    }]), n
                }(ld),
                dm = {
                    G: new lp,
                    y: new lz,
                    Y: new lY,
                    R: new lK,
                    u: new lW,
                    Q: new lX,
                    q: new lQ,
                    M: new lZ,
                    L: new lJ,
                    w: new l$,
                    I: new l0,
                    d: new l4,
                    D: new l3,
                    E: new l6,
                    e: new l7,
                    c: new l8,
                    i: new l9,
                    a: new de,
                    b: new dt,
                    B: new dn,
                    h: new dr,
                    H: new di,
                    K: new da,
                    k: new ds,
                    m: new du,
                    s: new dc,
                    S: new dl,
                    X: new dd,
                    x: new dp,
                    t: new df,
                    T: new dh
                },
                dv = /[yYQqMLwIdDecihHKkms]o|(\w)\1*|''|'(''|[^'])+('|$)|./g,
                db = /P+p+|P+|p+|''|'(''|[^'])+('|$)|./g,
                dg = /^'([^]*?)'?$/,
                dy = /''/g,
                dw = /\S/,
                dE = /[a-zA-Z]/;

            function dP(e, t, n, r) {
                sN(3, arguments);
                var i = String(e),
                    a = String(t),
                    o = null != (c = null != (l = null == r ? void 0 : r.locale) ? l : s_.locale) ? c : s7;
                if (!o.match) throw RangeError("locale must contain match property");
                var s = sk(null != (d = null != (p = null != (f = null != (h = null == r ? void 0 : r.firstWeekContainsDate) ? h : null == r || null == (m = r.locale) || null == (v = m.options) ? void 0 : v.firstWeekContainsDate) ? f : s_.firstWeekContainsDate) ? p : null == (b = s_.locale) || null == (g = b.options) ? void 0 : g.firstWeekContainsDate) ? d : 1);
                if (!(s >= 1 && s <= 7)) throw RangeError("firstWeekContainsDate must be between 1 and 7 inclusively");
                var u = sk(null != (y = null != (w = null != (E = null != (P = null == r ? void 0 : r.weekStartsOn) ? P : null == r || null == (S = r.locale) || null == (x = S.options) ? void 0 : x.weekStartsOn) ? E : s_.weekStartsOn) ? w : null == (T = s_.locale) || null == (C = T.options) ? void 0 : C.weekStartsOn) ? y : 0);
                if (!(u >= 0 && u <= 6)) throw RangeError("weekStartsOn must be between 0 and 6 inclusively");
                if ("" === a)
                    if ("" === i) return sI(n);
                    else return new Date(NaN);
                var c, l, d, p, f, h, m, v, b, g, y, w, E, P, S, x, T, C, N, I = {
                        firstWeekContainsDate: s,
                        weekStartsOn: u,
                        locale: o
                    },
                    k = [new ll],
                    D = a.match(db).map(function(e) {
                        var t = e[0];
                        return t in sW ? (0, sW[t])(e, o.formatLong) : e
                    }).join("").match(dv),
                    A = [],
                    R = c6(D);
                try {
                    for (R.s(); !(N = R.n()).done;) {
                        var M = function() {
                            var t = N.value;
                            !(null != r && r.useAdditionalWeekYearTokens) && s$(t) && s0(t, a, e), !(null != r && r.useAdditionalDayOfYearTokens) && sJ(t) && s0(t, a, e);
                            var n = t[0],
                                s = dm[n];
                            if (s) {
                                var u = s.incompatibleTokens;
                                if (Array.isArray(u)) {
                                    var c = A.find(function(e) {
                                        return u.includes(e.token) || e.token === n
                                    });
                                    if (c) throw RangeError("The format string mustn't contain `".concat(c.fullToken, "` and `").concat(t, "` at the same time"))
                                } else if ("*" === s.incompatibleTokens && A.length > 0) throw RangeError("The format string mustn't contain `".concat(t, "` and any other token at the same time"));
                                A.push({
                                    token: n,
                                    fullToken: t
                                });
                                var l = s.run(i, t, o.match, I);
                                if (!l) return {
                                    v: new Date(NaN)
                                };
                                k.push(l.setter), i = l.rest
                            } else {
                                if (n.match(dE)) throw RangeError("Format string contains an unescaped latin alphabet character `" + n + "`");
                                if ("''" === t ? t = "'" : "'" === n && (t = t.match(dg)[1].replace(dy, "'")), 0 !== i.indexOf(t)) return {
                                    v: new Date(NaN)
                                };
                                i = i.slice(t.length)
                            }
                        }();
                        if ("object" === sC(M)) return M.v
                    }
                } catch (e) {
                    R.e(e)
                } finally {
                    R.f()
                }
                if (i.length > 0 && dw.test(i)) return new Date(NaN);
                var _ = k.map(function(e) {
                        return e.priority
                    }).sort(function(e, t) {
                        return t - e
                    }).filter(function(e, t, n) {
                        return n.indexOf(e) === t
                    }).map(function(e) {
                        return k.filter(function(t) {
                            return t.priority === e
                        }).sort(function(e, t) {
                            return t.subPriority - e.subPriority
                        })
                    }).map(function(e) {
                        return e[0]
                    }),
                    O = sI(n);
                if (isNaN(O.getTime())) return new Date(NaN);
                var L, j = sD(O, sX(O)),
                    U = {},
                    B = c6(_);
                try {
                    for (B.s(); !(L = B.n()).done;) {
                        var H = L.value;
                        if (!H.validate(j, I)) return new Date(NaN);
                        var F = H.set(j, U, I);
                        Array.isArray(F) ? (j = F[0], function(e, t) {
                            if (null == e) throw TypeError("assign requires that input parameter not be null or undefined");
                            for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
                        }(U, F[1])) : j = F
                    }
                } catch (e) {
                    B.e(e)
                } finally {
                    B.f()
                }
                return j
            }
            var dS = function(e, t) {
                    return "".concat(e.toString().padStart(2, "0"), "/").concat(ur(dP(t.toString(), "yyyy", new Date), "yy"))
                },
                dx = function(e) {
                    if (!e.includes("/")) return [0, 0];
                    var t = Z(e.split("/"), 2),
                        n = t[0],
                        r = t[1];
                    return !n || !r || 1 > Number.parseInt(n, 10) || Number.parseInt(n, 10) > 12 || 2 !== r.length ? [0, 0] : [Number.parseInt(n, 10), Number.parseInt(ur(dP(Number.parseInt(r, 10).toString(), "yy", new Date), "yyyy"), 10)]
                },
                dT = function(e) {
                    var t = Z(dx(e), 2),
                        n = t[0],
                        r = t[1];
                    return 0 === n || 0 === r ? new Date : new Date(r, n - 1)
                },
                dC = function(e) {
                    var t = e.subscriptionId,
                        n = e.paymentProfiles,
                        r = e.defaultPaymentProfile,
                        i = e.isOpen,
                        a = e.isUserUnder18,
                        o = e.subscription,
                        s = e.onClose,
                        u = e.onSave,
                        c = e.onPaymentProfileExpirationUpdate,
                        l = e.fetchSavedPaymentProfiles,
                        d = (0, tD.useTranslation)().translate,
                        p = Z((0, B.useState)(!1), 2),
                        f = p[0],
                        h = p[1],
                        m = Z((0, B.useState)(!1), 2),
                        v = m[0],
                        b = m[1],
                        g = Z((0, B.useState)(null), 2),
                        y = (g[0], g[1]),
                        w = Z((0, B.useState)(r), 2),
                        E = w[0],
                        P = w[1],
                        S = Z((0, B.useState)(!1), 2),
                        x = S[0],
                        T = S[1],
                        C = Z((0, B.useState)(dS(r.providerPayload.ExpMonth, r.providerPayload.ExpYear)), 2),
                        N = C[0],
                        I = C[1],
                        k = uD().systemFeedbackService,
                        D = Z((0, B.useState)(!1), 2),
                        A = D[0],
                        R = D[1],
                        M = Z(H().useState(!1), 2),
                        _ = M[0],
                        O = M[1],
                        L = (0, B.useRef)(null),
                        j = (0, c1.useStripe)(),
                        F = (0, c1.useElements)(),
                        V = (0, B.useRef)("");
                    (0, B.useEffect)(function() {
                        if (!A) {
                            var e = new Date(E.providerPayload.ExpYear, E.providerPayload.ExpMonth - 1),
                                t = dT(N),
                                n = new Date(new Date().getFullYear(), new Date().getMonth());
                            b(t !== e && t >= n || E.id !== r.id), O(t < n || t < e)
                        }
                    }, [r.id, N, E, A]);
                    var G = (0, B.useCallback)(function() {
                            var e;
                            (null == (e = L.current) ? void 0 : e.scrollTop) && (L.current.scrollTop = 0), T(!1)
                        }, []),
                        q = (0, B.useCallback)(function() {
                            R(!1), G(), b(!1), h(!1), s()
                        }, [G, s]),
                        z = (0, B.useCallback)(function(e, i) {
                            return tj(function() {
                                var s, p, f, m, v, g;
                                return tU(this, function(y) {
                                    var w, P, S;
                                    switch (y.label) {
                                        case 0:
                                            if (uL(u_.CLICK_UPDATE_PAYMENT_METHOD, o), h(!0), b(!1), !i || !(dT(i) > new Date(E.providerPayload.ExpYear, E.providerPayload.ExpMonth - 1))) return [3, 4];
                                            f = (p = Z(dx(i), 2))[0], m = p[1], y.label = 1;
                                        case 1:
                                            return y.trys.push([1, 3, , 4]), (0, tB.fireEvent)(u3), [4, (w = f, P = m, tj(function() {
                                                return tU(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, tF.httpService.post(rE.url.updatePaymentProfile(e), {
                                                                expirationMonth: w,
                                                                expirationYear: P
                                                            })];
                                                        case 1:
                                                            return [2, 200 === t.sent().status]
                                                    }
                                                })
                                            })())];
                                        case 2:
                                            return y.sent(), s = "Description.PaymentExpirationUpdateSuccess", uL(u_.UPDATE_PAYMENT_METHOD_EXPIRATION_SUCCESS, o), (0, tB.fireEvent)(u5), c(E, f, m), [3, 4];
                                        case 3:
                                            return y.sent(), (0, tB.fireEvent)(u6), uL(u_.UPDATE_PAYMENT_METHOD_EXPIRATION_FAILURE, o), k.warning(d("Error.PaymentMethodUpdateFailed")), s = "", [3, 4];
                                        case 4:
                                            if ("" === s || e === r.id) return [3, 12];
                                            y.label = 5;
                                        case 5:
                                            return y.trys.push([5, 11, , 12]), (0, tB.fireEvent)(u3), [4, tj(function() {
                                                var n;
                                                return tU(this, function(r) {
                                                    switch (r.label) {
                                                        case 0:
                                                            return n = rE.url.updateSubscriptionPaymentProfile(t), [4, tF.httpService.post(n, {
                                                                paymentProfileId: e
                                                            })];
                                                        case 1:
                                                            return r.sent(), [2]
                                                    }
                                                })
                                            })()];
                                        case 6:
                                            if (y.sent(), (0, tB.fireEvent)(u5), uL(u_.UPDATE_PAYMENT_METHOD_SUCCESS, o), s = "Message.PaymentUpdateSuccess", !a) return [3, 10];
                                            y.label = 7;
                                        case 7:
                                            return y.trys.push([7, 9, , 10]), (0, tB.fireEvent)(u1), [4, (S = r.id, tj(function() {
                                                return tU(this, function(e) {
                                                    switch (e.label) {
                                                        case 0:
                                                            return [4, tF.httpService.delete(rE.url.updatePaymentProfile(S))];
                                                        case 1:
                                                            return [2, 200 === e.sent().status]
                                                    }
                                                })
                                            })())];
                                        case 8:
                                            return y.sent(), (0, tB.fireEvent)(u2), [3, 10];
                                        case 9:
                                            throw v = y.sent(), (0, tB.fireEvent)(u4), v;
                                        case 10:
                                            return [3, 12];
                                        case 11:
                                            return y.sent(), (0, tB.fireEvent)(u6), uL(u_.UPDATE_PAYMENT_METHOD_FAILURE, o), k.warning(d("Error.PaymentMethodUpdateFailed")), G(), h(!1), q(), [3, 12];
                                        case 12:
                                            if (G(), h(!1), void 0 === s || "" === s || (k.success(d(s)), "Message.PaymentUpdateSuccess" !== s)) return [3, 15];
                                            if (void 0 !== (g = n.find(function(t) {
                                                    return t.id === e
                                                }))) return [3, 14];
                                            return [4, l()];
                                        case 13:
                                            g = y.sent().find(function(t) {
                                                return t.id === e
                                            }), y.label = 14;
                                        case 14:
                                            u(g), y.label = 15;
                                        case 15:
                                            return q(), [2]
                                    }
                                })
                            })()
                        }, [G, q, r.id, l, a, c, u, n, E, o, t, k, d]),
                        Y = (0, B.useCallback)(function() {
                            return tj(function() {
                                var e;
                                return tU(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            var n;
                                            return t.trys.push([0, 2, , 3]), [4, (n = V.current, tj(function() {
                                                var e, t;
                                                return tU(this, function(r) {
                                                    switch (r.label) {
                                                        case 0:
                                                            return [4, tF.httpService.get(rE.url.verifyPaymentProfileCreation(n))];
                                                        case 1:
                                                            return [2, null == (t = r.sent()) || null == (e = t.data) ? void 0 : e.id]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (e = t.sent()) return [2, e];
                                            return [3, 3];
                                        case 2:
                                            return t.sent(), [3, 3];
                                        case 3:
                                            return [2, ""]
                                    }
                                })
                            })()
                        }, []),
                        K = (0, B.useCallback)(function(e, t, n) {
                            return tj(function() {
                                var r;
                                return tU(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            return i.trys.push([0, 4, , 5]), [4, e()];
                                        case 1:
                                            if (void 0 === (r = i.sent()) || "" === r) return [3, 3];
                                            return [4, z(r, "")];
                                        case 2:
                                            return i.sent(), uL(u_.UPDATE_PAYMENT_METHOD_ADD_CARD_SUCCESS, o), h(!1), [2];
                                        case 3:
                                            if (0 === n) return h(!1), [2];
                                            return setTimeout(function() {
                                                return tj(function() {
                                                    return tU(this, function(r) {
                                                        switch (r.label) {
                                                            case 0:
                                                                return [4, K(e, t, n - 1)];
                                                            case 1:
                                                                return r.sent(), [2]
                                                        }
                                                    })
                                                })()
                                            }, t), [3, 5];
                                        case 4:
                                            return i.sent(), k.warning(d("Description.SavedCreditCard.SavePaymentMethodSomethingWentWrong")), [3, 5];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        }, [o, k, d, z]),
                        W = (0, B.useCallback)(function() {
                            return tj(function() {
                                var e, t, n, r, i, s, u, c, l;
                                return tU(this, function(p) {
                                    switch (p.label) {
                                        case 0:
                                            if (!j || !F) return [2];
                                            h(!0), t = {
                                                payment_method_data: {
                                                    billing_details: {},
                                                    allow_redisplay: e = a ? "limited" : "always"
                                                }
                                            }, p.label = 1;
                                        case 1:
                                            return p.trys.push([1, 7, , 8]), [4, j.confirmSetup({
                                                elements: F,
                                                confirmParams: t,
                                                redirect: "if_required"
                                            })];
                                        case 2:
                                            if ((null == (i = p.sent()) || null == (n = i.setupIntent) ? void 0 : n.status) !== "succeeded") return [3, 5];
                                            if (V.current = null != (s = null == i || null == (c = i.setupIntent) || null == (u = c.payment_method) ? void 0 : u.toString()) ? s : "", !V.current) return [3, 4];
                                            return [4, K(Y, 3e3, 3)];
                                        case 3:
                                            p.sent(), p.label = 4;
                                        case 4:
                                            return "limited" === e && (0, tB.fireEvent)(uY), [3, 6];
                                        case 5:
                                            if (null == i || null == (r = i.error) ? void 0 : r.code) {
                                                switch (uL(u_.UPDATE_PAYMENT_METHOD_ADD_CARD_FAILURE, o), i.error.code) {
                                                    case "incorrect_cvc":
                                                    case "expired_card":
                                                        y(null == i || null == (l = i.error) ? void 0 : l.code);
                                                        break;
                                                    case "card_declined":
                                                        k.warning(d("Description.SavedCreditCard.CardDeclinedErrorMessage")), q();
                                                        break;
                                                    default:
                                                        k.warning(d("MessageUnknownError"))
                                                }
                                                h(!1)
                                            }
                                            p.label = 6;
                                        case 6:
                                            return [3, 8];
                                        case 7:
                                            return p.sent(), h(!1), [3, 8];
                                        case 8:
                                            return [2]
                                    }
                                })
                            })()
                        }, [j, F, a, K, Y, o, k, d, q]),
                        X = (0, B.useCallback)(function(e) {
                            return (0, U.jsxs)("div", {
                                className: "payment-method-container",
                                children: [(0, U.jsx)("span", {
                                    className: iu()("card-icon", iB(e.providerPayload.CardNetwork))
                                }), (0, U.jsxs)("span", {
                                    className: "card-four-digits text-emphasis",
                                    children: ["****", e.providerPayload.Last4Digits]
                                })]
                            })
                        }, []),
                        Q = {
                            __html: d("Description.SavedCreditCard.StripeUpdatePaymentMethodDisclosure", {
                                RobloxTermsLinkStart: '<a href="https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use" class="text-link" target="_blank">',
                                RobloxTermsLinkEnd: "</a>",
                                RobloxPrivacyPolicyLinkStart: '<a href=\'https://help.roblox.com/hc/articles/115004630823-Roblox-Privacy-and-Cookie-Policy\' class="text-link" target="_blank">',
                                RobloxPrivacyPolicyLinkEnd: "</a>",
                                StripeTermsOfUseLinkStart: '<a href="https://stripe.com/legal/end-users" class="text-link" target="_blank">',
                                StripeTermsOfUseLinkEnd: "</a>",
                                StripePrivacyPolicyLinkStart: '<a href=\'https://stripe.com/privacy\' class="text-link" target="_blank">',
                                StripePrivacyPolicyLinkEnd: "</a>"
                            })
                        },
                        J = (0, B.useCallback)(function(e) {
                            return (0, U.jsx)("button", {
                                type: "button",
                                className: "dropdown-selection-button",
                                onClick: function() {
                                    P(e), h(e.id === r.id), I(dS(e.providerPayload.ExpMonth, e.providerPayload.ExpYear)), G(), R(!1), b(!0)
                                },
                                children: X(e)
                            }, e.id)
                        }, [G, r.id, X]);
                    return void 0 === r ? (0, U.jsx)(B.Fragment, {}) : (0, U.jsxs)(ic.Modal, {
                        show: i,
                        onHide: q,
                        size: "md",
                        className: "subscription-update-payment-method",
                        children: [(0, U.jsx)(ic.Modal.Header, {
                            title: d("Heading.SavedCreditCard.UpdatePaymentMethod"),
                            onClose: q
                        }), (0, U.jsxs)(ic.Modal.Body, {
                            children: [(0, U.jsx)("div", {
                                className: "modal-description font-header-2 text-emphasis",
                                children: d("Heading.SavedCreditCard.CreditOrDebitCard")
                            }), (0, U.jsxs)("div", {
                                className: "custom-select",
                                children: [(0, U.jsxs)("button", {
                                    id: "select-payment-profile-button",
                                    type: "button",
                                    role: "combobox",
                                    className: iu()("select-button", {
                                        active: x
                                    }),
                                    "aria-labelledby": "select-payment-profile-button",
                                    "aria-haspopup": "listbox",
                                    "aria-expanded": "false",
                                    "aria-controls": "select-payment-profile-dropdown",
                                    onClick: function() {
                                        x ? G() : T(!0)
                                    },
                                    children: [!A && X(E), A && (0, U.jsx)("span", {
                                        className: "text-emphasis",
                                        children: d("Heading.NewCreditOrDebitCard")
                                    }), (0, U.jsx)("span", {
                                        className: x ? "icon-up" : "icon-down"
                                    })]
                                }), (0, U.jsxs)("div", {
                                    id: "select-payment-profile-dropdown",
                                    role: "listbox",
                                    ref: L,
                                    className: iu()("select-dropdown", {
                                        active: x
                                    }),
                                    children: [!a && n.filter(function(e) {
                                        return e.providerPayload !== E.providerPayload
                                    }).map(function(e) {
                                        return J(e)
                                    }), (0, U.jsx)("button", {
                                        type: "button",
                                        className: "dropdown-selection-button",
                                        onClick: function() {
                                            G(), uL(u_.UPDATE_PAYMENT_METHOD_ADD_CARD_CLICKED, o), R(!0)
                                        },
                                        children: (0, U.jsx)("div", {
                                            className: "text-emphasis payment-method-container ",
                                            children: d("Heading.NewCreditOrDebitCard")
                                        })
                                    })]
                                })]
                            }), !A && (0, U.jsxs)(B.Fragment, {
                                children: [(0, U.jsx)("div", {
                                    className: "font-caption-header text-emphasis",
                                    children: d("Label.Expiration")
                                }), (0, U.jsx)("input", {
                                    type: "string",
                                    name: "expiration",
                                    placeholder: "MM/YY",
                                    className: "expiry-input ".concat(_ ? "error-input" : ""),
                                    value: N,
                                    inputMode: "numeric",
                                    onChange: function(e) {
                                        var t = e.target.value;
                                        N.startsWith(t) || (N.length >= 2 && t.startsWith("1/") && (t = "0".concat(t)), (t = t.replace(/\D/g, "")).length > 4 && (t = t.slice(0, 4)), 1 === t.length && "0" !== t && "1" !== t ? t = "0".concat(t, "/") : 2 === t.length && Number(t) > 12 ? t = "0".concat(t.slice(0, 1), "/").concat(t.slice(1)) : t.length >= 2 && t.length <= 4 && (t = "".concat(t.slice(0, 2), "/").concat(t.slice(2)))), I(t)
                                    }
                                }), _ && (0, U.jsx)("div", {
                                    className: "font-caption-body input-error-text",
                                    children: d("Error.InvalidExpirationDate")
                                })]
                            }), A && (0, U.jsx)(c3, {
                                showEmail: !1,
                                showDisclosure: !1,
                                onFormStatusChange: function(e) {
                                    return b(e)
                                }
                            })]
                        }), (0, U.jsx)("div", {
                            className: "footer-divider"
                        }), (0, U.jsxs)(ic.Modal.Footer, {
                            children: [(0, U.jsx)("span", {
                                className: "font-caption-body",
                                dangerouslySetInnerHTML: Q
                            }), (0, U.jsxs)("div", {
                                className: "modal-buttons",
                                children: [(0, U.jsx)(ic.Button, {
                                    variant: ic.Button.variants.secondary,
                                    width: ic.Button.widths.full,
                                    size: ic.Button.sizes.large,
                                    className: "action-button",
                                    onClick: q,
                                    children: d("Action.Cancel")
                                }), (0, U.jsxs)(ic.Button, {
                                    width: ic.Button.widths.full,
                                    size: ic.Button.sizes.large,
                                    className: "action-button",
                                    isLoading: f,
                                    isDisabled: !v,
                                    onClick: function() {
                                        return tj(function() {
                                            return tU(this, function(e) {
                                                switch (e.label) {
                                                    case 0:
                                                        if (A) return [3, 2];
                                                        return [4, z(E.id, N)];
                                                    case 1:
                                                        e.sent(), e.label = 2;
                                                    case 2:
                                                        if (!A) return [3, 4];
                                                        return [4, W()];
                                                    case 3:
                                                        e.sent(), e.label = 4;
                                                    case 4:
                                                        return [2]
                                                }
                                            })
                                        })()
                                    },
                                    children: [!f && d("Action.Save"), f && (0, U.jsx)("span", {
                                        className: "spinner spinner-sm"
                                    })]
                                })]
                            })]
                        })]
                    })
                };

            function dN(e, t) {
                sN(2, arguments);
                var n = sI(e),
                    r = sI(t),
                    i = n.getTime() - r.getTime();
                return i < 0 ? -1 : i > 0 ? 1 : i
            }
            var dI = function(e, t) {
                return (dI = Object.setPrototypeOf || er({
                    __proto__: []
                }, Array) && function(e, t) {
                    e.__proto__ = t
                } || function(e, t) {
                    for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
                })(e, t)
            };

            function dk(e, t, n, r) {
                return new(n || (n = Promise))(function(i, a) {
                    function o(e) {
                        try {
                            u(r.next(e))
                        } catch (e) {
                            a(e)
                        }
                    }

                    function s(e) {
                        try {
                            u(r.throw(e))
                        } catch (e) {
                            a(e)
                        }
                    }

                    function u(e) {
                        var t;
                        e.done ? i(e.value) : (er(t = e.value, n) ? t : new n(function(e) {
                            e(t)
                        })).then(o, s)
                    }
                    u((r = r.apply(e, t || [])).next())
                })
            }

            function dD(e, t) {
                var n, r, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
                return o.next = s(0), o.throw = s(1), o.return = s(2), "function" == typeof Symbol && (o[Symbol.iterator] = function() {
                    return this
                }), o;

                function s(s) {
                    return function(u) {
                        var c = [s, u];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, c[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & c[0] ? r.return : c[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, c[1])).done) return i;
                            switch (r = 0, i && (c = [2 & c[0], i.value]), c[0]) {
                                case 0:
                                case 1:
                                    i = c;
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
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!i || c[1] > i[0] && c[1] < i[3])) {
                                        a.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && a.label < i[1]) {
                                        a.label = i[1], i = c;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(c);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            c = t.call(e, a)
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

            function dA(e) {
                var t;
                return null == (t = e) ? t : {
                    amount: t.amount,
                    source: t.source
                }
            }

            function dR(e) {
                return e
            }
            "function" == typeof SuppressedError && SuppressedError;

            function dM(e) {
                var t, n;
                return null == (t = e) ? t : {
                    id: t.id,
                    universeId: t.universeId,
                    rootPlaceId: t.rootPlaceId,
                    universeName: t.universeName,
                    serverName: t.serverName,
                    ownerUserId: t.ownerUserId,
                    ownerUsername: t.ownerUsername,
                    expirationTime: new Date(t.expirationTime),
                    status: t.status,
                    hasPurchaseSchedule: t.hasPurchaseSchedule,
                    joinEnabled: t.joinEnabled,
                    renewalPrice: null == (n = t.renewalPrice) ? n : {
                        priceInRobux: n.priceInRobux,
                        discounts: n.discounts.map(dA)
                    },
                    metadataTags: t.metadataTags.map(dR)
                }
            }
            var d_ = new(function(e) {
                    function t() {
                        return null !== e && e.apply(this, arguments) || this
                    }
                    return function(e, t) {
                        if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

                        function n() {
                            this.constructor = e
                        }
                        dI(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
                    }(t, e), t.prototype.privateServersGetPrivateServersSystemSettingsRaw = function(e) {
                        return dk(this, void 0, void 0, function() {
                            var t, n;
                            return dD(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        return t = {}, n = {}, [4, this.request({
                                            path: "/v2/private-servers/system-settings",
                                            schemaPath: "/v2/private-servers/system-settings",
                                            method: "GET",
                                            headers: n,
                                            query: t
                                        }, e)];
                                    case 1:
                                        return [2, new nq(r.sent(), function(e) {
                                            return null == e ? e : {
                                                enforcementStartDate: new Date(e.enforcementStartDate),
                                                plusFreePrivateServerCap: e.plusFreePrivateServerCap,
                                                displayPlusFreePrivateServers: e.displayPlusFreePrivateServers
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.privateServersGetPrivateServersSystemSettings = function(e) {
                        return dk(this, void 0, void 0, function() {
                            return dD(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return [4, this.privateServersGetPrivateServersSystemSettingsRaw(e)];
                                    case 1:
                                        return [4, t.sent().value()];
                                    case 2:
                                        return [2, t.sent()]
                                }
                            })
                        })
                    }, t.prototype.privateServersListUserPrivateServersRaw = function(e, t) {
                        return dk(this, void 0, void 0, function() {
                            var n, r;
                            return dD(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        if (null === e.userId || void 0 === e.userId) throw new nV("userId", "Required parameter requestParameters.userId was null or undefined when calling privateServersListUserPrivateServers.");
                                        return n = {}, void 0 !== e.pageToken && (n.pageToken = e.pageToken), void 0 !== e.pageSize && (n.pageSize = e.pageSize), r = {}, [4, this.request({
                                            path: "/v2/users/{userId}/private-servers".replace("{".concat("userId", "}"), encodeURIComponent(String(e.userId))),
                                            schemaPath: "/v2/users/{userId}/private-servers",
                                            method: "GET",
                                            headers: r,
                                            query: n
                                        }, t)];
                                    case 1:
                                        return [2, new nq(i.sent(), function(e) {
                                            return null == e ? e : {
                                                privateServers: e.privateServers.map(dM),
                                                nextPageToken: e.nextPageToken
                                            }
                                        })]
                                }
                            })
                        })
                    }, t.prototype.privateServersListUserPrivateServers = function(e, t) {
                        return dk(this, void 0, void 0, function() {
                            return dD(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, this.privateServersListUserPrivateServersRaw(e, t)];
                                    case 1:
                                        return [4, n.sent().value()];
                                    case 2:
                                        return [2, n.sent()]
                                }
                            })
                        })
                    }, t
                }(nB))(new nY({
                    basePath: "".concat(rC().apiGatewayUrl, "/private-servers-api-v2"),
                    credentials: "include"
                })),
                dO = function(e) {
                    var t, n, r, i, a = e.privateServer,
                        o = e.willRenew,
                        s = e.open,
                        u = e.setOpen,
                        c = e.onConfirm,
                        l = e.submitting,
                        d = (0, tD.useTranslation)().translate,
                        p = a.expirationDate.toLocaleDateString(void 0, {
                            day: "2-digit",
                            month: "short",
                            year: "numeric"
                        }),
                        f = (0, tF.escapeHtml)()(a.name),
                        h = (0, tF.escapeHtml)()(a.universeName);
                    return o ? (t = d("Heading.Unsubscribe"), n = d("Text.UnsubscribePrivateServer", {
                        privateServerName: f,
                        privateServerProviderName: h,
                        expiryDate: p
                    }), r = d("Heading.Unsubscribe")) : (t = d("Heading.RenewSubscription"), n = (0, U.jsx)("div", {
                        dangerouslySetInnerHTML: {
                            __html: d("Text.RenewPrivateServerSubscription.V2", {
                                privateServerName: f,
                                privateServerProviderName: h,
                                robuxIcon: "<span class='icon-robux-16x16'></span>",
                                priceInRobux: null != (i = a.priceInRobux) ? i : 0
                            })
                        }
                    }), r = d("Button.Renew")), (0, U.jsxs)(tM.Dialog, {
                        className: "private-server-subscription-modal",
                        maxWidth: "Medium",
                        open: s,
                        onClose: function() {
                            return u(!1)
                        },
                        TransitionProps: {
                            timeout: 0
                        },
                        children: [(0, U.jsx)(tM.DialogTitle, {
                            className: "private-server-subscription-modal-title",
                            children: t
                        }), (0, U.jsx)(tM.DialogContent, {
                            className: "private-server-subscription-modal-content",
                            dividers: !0,
                            children: (0, U.jsx)(tM.DialogContentText, {
                                children: n
                            })
                        }), (0, U.jsxs)(tM.DialogActions, {
                            className: "private-server-subscription-modal-footer",
                            children: [(0, U.jsx)(tM.Button, {
                                className: "action-button",
                                variant: "contained",
                                color: "secondary",
                                onClick: function() {
                                    return u(!1)
                                },
                                children: d("Action.Dialog.Cancel")
                            }), (0, U.jsx)(tM.Button, {
                                className: "action-button",
                                variant: "contained",
                                onClick: c,
                                disabled: l,
                                children: r
                            })]
                        })]
                    })
                },
                dL = function(e) {
                    var t = e.privateServer,
                        n = e.onBack,
                        r = (0, tD.useTranslation)().translate,
                        i = uD().systemFeedbackService,
                        a = Z((0, B.useState)(!1), 2),
                        o = a[0],
                        s = a[1],
                        u = Z((0, B.useState)(!1), 2),
                        c = u[0],
                        l = u[1],
                        d = Z((0, B.useState)(t.willRenew), 2),
                        p = d[0],
                        f = d[1],
                        h = Z((0, B.useState)(t.priceInRobux), 2),
                        m = h[0],
                        v = h[1],
                        b = Z((0, B.useState)(t.expirationDate), 2),
                        g = b[0],
                        y = b[1],
                        w = "/private-server/configure/".concat(t.privateServerId),
                        E = r("Label.PrivateServer", {
                            privateServerName: t.name
                        }),
                        P = p ? r("Heading.Unsubscribe") : r("Heading.RenewSubscription"),
                        S = i6({
                            expirationDate: g,
                            willRenew: p,
                            benefitCapOutcome: t.benefitCapOutcome,
                            firstRenewalOnOrAfterEnforcement: t.firstRenewalOnOrAfterEnforcement
                        }),
                        x = S.expiryDateWithCap,
                        T = S.renewalDateWithCap,
                        C = "becomesPaid" === t.benefitCapOutcome ? t.firstRenewalOnOrAfterEnforcement : void 0,
                        N = (0, B.useCallback)(function() {
                            return tj(function() {
                                var e;
                                return tU(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            s(!0), n.label = 1;
                                        case 1:
                                            var a, o;
                                            return n.trys.push([1, 3, 4, 5]), [4, (a = {
                                                price: null != m ? m : 0,
                                                active: !p
                                            }, o = t.privateServerId.toString(), tj(function() {
                                                var e;
                                                return tU(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, tF.httpService.patch(rE.url.updateVipServerSubscription(o), Y({}, a))];
                                                        case 1:
                                                            return [2, J(Y({}, e = t.sent().data), {
                                                                expirationDate: new Date(e.expirationDate)
                                                            })]
                                                    }
                                                })
                                            })())];
                                        case 2:
                                            return e = n.sent(), i.success(r("Message.PrivateServerChanged")), f(e.active), v(e.price), y(e.expirationDate), [3, 5];
                                        case 3:
                                            return n.sent(), i.warning(r("Error.GenericError")), [3, 5];
                                        case 4:
                                            return s(!1), l(!1), [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        }, [m, t.privateServerId, s, f, v, y, l, i, r, p]);
                    return (0, U.jsx)("div", {
                        children: (0, U.jsxs)("div", {
                            className: "subscription-details-container private-server-details-container",
                            children: [(0, U.jsxs)("button", {
                                type: "button",
                                onClick: n,
                                className: "details-back-button btn-generic-back-sm",
                                children: [(0, U.jsx)("span", {
                                    className: "icon-back"
                                }), r("Action.Back")]
                            }), (0, U.jsxs)("div", {
                                className: "details-info",
                                children: [(0, U.jsx)(dO, {
                                    privateServer: t,
                                    open: c,
                                    setOpen: l,
                                    onConfirm: N,
                                    willRenew: p,
                                    submitting: o
                                }), (0, U.jsxs)("div", {
                                    className: "thumbnail-and-button-container",
                                    children: [(0, U.jsx)("div", {
                                        className: "detail-card-icon-container",
                                        children: (0, U.jsx)(il.Thumbnail2d, {
                                            targetId: t.universeId,
                                            type: il.ThumbnailTypes.gameIcon,
                                            imgClassName: "detail-icon",
                                            containerClass: "thumbnail-detail-container",
                                            altName: t.universeName
                                        })
                                    }), (0, U.jsx)(tM.Button, {
                                        variant: "contained",
                                        className: "subscribe-button",
                                        color: p ? "secondary" : void 0,
                                        disabled: o || c,
                                        onClick: function() {
                                            return l(!0)
                                        },
                                        children: P
                                    })]
                                }), (0, U.jsx)("h2", {
                                    className: "detail-subscription-name",
                                    children: E
                                }), (0, U.jsx)(tM.Link, {
                                    href: "/games/".concat(t.placeId),
                                    underline: "hover",
                                    className: "text-description",
                                    children: t.universeName
                                }), (0, U.jsx)(iM, {
                                    priceInRobux: m,
                                    totalDiscountAmountInRobux: t.totalDiscountAmountInRobux,
                                    freeUntil: C
                                }), (0, U.jsx)(i_, {
                                    expiration: x,
                                    renewal: T
                                }), (0, U.jsx)(tM.Button, {
                                    variant: "text",
                                    component: "a",
                                    size: "small",
                                    startIcon: (0, U.jsx)(tM.EditIcon, {}),
                                    href: w,
                                    className: "configure-private-server-button",
                                    children: r("Label.ConfigurePrivateServer")
                                }), (0, U.jsx)(tM.Divider, {
                                    className: "divider"
                                })]
                            })]
                        })
                    })
                },
                dj = function(e) {
                    var t, n, r, i, a = null != (t = null == (r = e.renewalPrice) ? void 0 : r.discounts) ? t : [];
                    return {
                        active: e.joinEnabled,
                        expirationDate: e.expirationTime,
                        privateServerId: e.id,
                        name: e.serverName,
                        ownerId: e.ownerUserId,
                        ownerName: e.ownerUsername,
                        placeId: e.rootPlaceId,
                        priceInRobux: null != (n = null == (i = e.renewalPrice) ? void 0 : i.priceInRobux) ? n : null,
                        universeId: e.universeId,
                        universeName: e.universeName,
                        willRenew: "Active" === e.status && e.hasPurchaseSchedule,
                        purchaseScheduleId: null,
                        totalDiscountAmountInRobux: a.length > 0 ? a.reduce(function(e, t) {
                            return e + t.amount
                        }, 0) : null,
                        metadata: {
                            privateServerSubscriptionTags: e.metadataTags
                        }
                    }
                },
                dU = function() {
                    return ["privateServers", "all"]
                },
                dB = function(e, t) {
                    return tj(function() {
                        var n;
                        return tU(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    return [4, d_.privateServersListUserPrivateServers({
                                        userId: e,
                                        pageSize: 100,
                                        pageToken: t
                                    })];
                                case 1:
                                    return [2, {
                                        servers: (n = r.sent()).privateServers.map(dj),
                                        nextPageToken: n.nextPageToken
                                    }]
                            }
                        })
                    })()
                },
                dH = [],
                dF = [],
                dV = function() {
                    var e = Z((0, B.useState)(null), 2),
                        t = e[0],
                        n = e[1],
                        r = Z((0, B.useState)([]), 2),
                        i = r[0],
                        a = r[1],
                        o = Z((0, B.useState)([]), 2),
                        s = o[0],
                        u = o[1],
                        c = Z((0, B.useState)(null), 2),
                        l = c[0],
                        d = c[1],
                        p = Z((0, B.useState)(!1), 2),
                        f = p[0],
                        h = p[1],
                        m = Z((0, B.useState)({
                            creditBalance: 0,
                            currencyCode: ""
                        }), 2),
                        v = m[0],
                        b = m[1],
                        g = Z((0, B.useState)(1), 2),
                        y = g[0],
                        w = g[1],
                        E = Z((0, B.useState)({
                            isWebPurchasingEnabled: !1,
                            isSubscriptionPaymentProfileUpdatingEnabled: !1
                        }), 2),
                        P = E[0],
                        S = E[1],
                        x = (0, tD.useTranslation)().translate,
                        T = Z((0, B.useState)(null), 2),
                        C = T[0],
                        N = T[1],
                        I = Z((0, B.useState)(!1), 2),
                        k = I[0],
                        D = I[1],
                        A = Z((0, B.useState)(null), 2),
                        R = A[0],
                        M = A[1],
                        _ = Z((0, B.useState)(!1), 2),
                        O = _[0],
                        L = _[1],
                        j = Z((0, B.useState)(!1), 2),
                        F = j[0],
                        V = j[1],
                        G = Z((0, B.useState)(), 2),
                        q = G[0],
                        z = G[1],
                        K = Z((0, B.useState)(void 0), 2),
                        W = K[0],
                        X = K[1],
                        Q = Z((0, B.useState)([]), 2),
                        $ = Q[0],
                        ee = Q[1],
                        et = Z((0, B.useState)(!0), 2),
                        en = et[0],
                        er = et[1],
                        ei = Z((0, B.useState)(!1), 2),
                        ea = ei[0],
                        eo = ei[1],
                        es = Z((0, B.useState)(!1), 2),
                        eu = es[0],
                        el = es[1],
                        ed = Z((0, B.useState)(null), 2),
                        ep = ed[0],
                        ef = ed[1],
                        eh = Z((0, B.useState)(null), 2),
                        em = eh[0],
                        ev = eh[1],
                        eb = Z((0, B.useState)(!1), 2),
                        eg = eb[0],
                        ey = eb[1],
                        ew = function() {
                            return ey(!1)
                        },
                        eE = function(e) {
                            uL(u_.CLICK_EDIT_PAYMENT_METHOD, e), ey(!0)
                        },
                        eP = (0, tA.useHistory)(),
                        eS = uD(),
                        ex = eS.SystemFeedback,
                        eT = eS.systemFeedbackService,
                        eC = (0, tR.useQueryClient)(),
                        eN = function() {
                            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                            return (0, tR.useQuery)(Y({
                                queryKey: ["privateServers", "systemSettings"],
                                queryFn: function(e) {
                                    var t = e.signal;
                                    return d_.privateServersGetPrivateServersSystemSettings({
                                        signal: t
                                    })
                                },
                                retry: 3
                            }, e))
                        }(),
                        eI = eN.data,
                        ek = eN.isError,
                        eD = function() {
                            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                            return (0, tR.useQuery)(Y({
                                queryKey: dU(),
                                queryFn: function() {
                                    return tj(function() {
                                        var e, t, n, r, i;
                                        return tU(this, function(a) {
                                            switch (a.label) {
                                                case 0:
                                                    if (!(e = tH.authenticatedUser.id)) return [2, []];
                                                    return r6("ListPrivateServerSubscriptionsCalled"), [4, dB(e)];
                                                case 1:
                                                    n = ec((t = a.sent()).servers), r = 1, a.label = 2;
                                                case 2:
                                                    if (!(r < 100 && t.nextPageToken)) return [3, 5];
                                                    return [4, dB(e, t.nextPageToken)];
                                                case 3:
                                                    t = a.sent(), (i = n).push.apply(i, ec(t.servers)), a.label = 4;
                                                case 4:
                                                    return r += 1, [3, 2];
                                                case 5:
                                                    return r6("ListPrivateServerSubscriptionsSucceeded"), [2, n]
                                            }
                                        })
                                    })()
                                },
                                retry: !1
                            }, e))
                        }({
                            onError: function() {
                                return eT.warning(x("MessageUnknownError"))
                            }
                        }).data,
                        eA = void 0 === eD ? dH : eD,
                        eR = (0, B.useMemo)(function() {
                            var e = null != eI ? eI : ek ? iJ : void 0;
                            if (void 0 === e) return dF;
                            var t = eA.filter(e.displayPlusFreePrivateServers ? i3 : i4);
                            return e.displayPlusFreePrivateServers ? i7(t, e) : t.map(function(e) {
                                return J(Y({}, e), {
                                    benefitCapOutcome: "none",
                                    firstRenewalOnOrAfterEnforcement: new Date(0)
                                })
                            })
                        }, [eA, eI, ek]),
                        eM = function() {
                            return tj(function() {
                                var e, t;
                                return tU(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return n.trys.push([0, 2, , 3]), (0, tB.fireEvent)(uJ), [4, tj(function() {
                                                return tU(this, function(e) {
                                                    return [2, tF.httpService.get(rE.url.getSavedPaymentProfiles())]
                                                })
                                            })()];
                                        case 1:
                                            if ((null == (t = n.sent()) || null == (e = t.data) ? void 0 : e.length) > 0) return ee(t.data.slice()), [2, t.data];
                                            return (0, tB.fireEvent)(u$), [3, 3];
                                        case 2:
                                            return n.sent(), (0, tB.fireEvent)(u0), [3, 3];
                                        case 3:
                                            return [2, []]
                                    }
                                })
                            })()
                        },
                        e_ = (0, B.useCallback)(function(e) {
                            n(e), N(e)
                        }, [n, N]);
                    (0, B.useEffect)(function() {
                        uL(u_.PAGE_LOAD)
                    }, []), (0, B.useEffect)(function() {
                        if (0 !== i.length) {
                            var e = new URLSearchParams(window.location.search),
                                n = e.get("id"),
                                r = e.get("type");
                            if (n && r) {
                                var a = it(r, n);
                                if (a) {
                                    var o = i.find(function(e) {
                                        return e.subscriptionTargetKey === a
                                    });
                                    o && (N(o), D(!0), uL(u_.EMAIL_REFERER_PAGE_LOAD, o))
                                }
                                return
                            }
                            var s = window.location.hash;
                            if (s.startsWith("#!/subscriptions?subscription=")) {
                                var u = s.substring(30);
                                if (null !== u && "" !== u)
                                    if (u.startsWith("PRM")) L(!0), N(t), uL(u_.EMAIL_REFERER_PAGE_LOAD);
                                    else {
                                        var c = i.find(function(e) {
                                            return e.subscriptionTargetKey === u
                                        });
                                        c && (N(c), uL(u_.EMAIL_REFERER_PAGE_LOAD, c))
                                    }
                            }
                        }
                    }, [C, t, i]), (0, B.useEffect)(function() {
                        tj(function() {
                            return tU(this, function(e) {
                                return [2, tF.httpService.get(rE.url.getStripeEnabledForUserConfig())]
                            })
                        })().then(function(e) {
                            el(e.data.isPaymentProviderEnabledForUser), eo(e.data.isUserVpcApproved)
                        }).catch(function() {
                            el(!1), eo(!1)
                        }), eM().catch(function() {
                            return eT.warning("Failed to load payment profiles")
                        }), tj(function() {
                            return tU(this, function(e) {
                                return [2, tF.httpService.get(rE.url.getUserBirthdateUrlConfig())]
                            })
                        })().then(function(e) {
                            var t, n, r;
                            er((t = e.data.birthDay, n = e.data.birthMonth, r = e.data.birthYear, 18 > function(e, t) {
                                sN(2, arguments);
                                var n = sI(e),
                                    r = sI(t),
                                    i = dN(n, r),
                                    a = Math.abs(function(e, t) {
                                        sN(2, arguments);
                                        var n = sI(e),
                                            r = sI(t);
                                        return n.getFullYear() - r.getFullYear()
                                    }(n, r));
                                n.setFullYear(1584), r.setFullYear(1584);
                                var o = dN(n, r) === -i,
                                    s = i * (a - Number(o));
                                return 0 === s ? 0 : s
                            }(new Date, new Date(r, n - 1, t))))
                        }).catch(function() {
                            eT.warning("Something went wrong.")
                        }), tj(function() {
                            return tU(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        return [4, tF.httpService.get(rE.url.getSubscriptionMetadata)];
                                    case 1:
                                        return [2, e.sent().data]
                                }
                            })
                        })().then(function(e) {
                            return S(e)
                        }).catch(function() {
                            return S({
                                isWebPurchasingEnabled: !1,
                                isSubscriptionPaymentProfileUpdatingEnabled: !1
                            })
                        })
                    }, [eT]), (0, B.useEffect)(function() {
                        if (t) {
                            var e, n, r, i, a;
                            t.showLowBalanceNotification = F, void 0 !== q && (t.paymentProvider = q), t.cardInfo = {
                                cardNetwork: null != (e = null == W ? void 0 : W.providerPayload.CardNetwork) ? e : "",
                                last4Digits: null != (n = null == W ? void 0 : W.providerPayload.Last4Digits) ? n : "",
                                expMonth: null != (r = null == W ? void 0 : W.providerPayload.ExpMonth) ? r : 0,
                                expYear: null != (i = null == W ? void 0 : W.providerPayload.ExpYear) ? i : 0
                            }, t.paymentProfileId = null != (a = null == W ? void 0 : W.id) ? a : "", (null == W ? void 0 : W.providerPayload.CardNetwork) && (null == W ? void 0 : W.providerPayload.Last4Digits) && (null == W ? void 0 : W.providerPayload.ExpMonth) && (null == W ? void 0 : W.providerPayload.ExpYear) && (t.purchasePlatform = rp.DESKTOP)
                        }
                    }, [F, t, q, null == W ? void 0 : W.providerPayload.CardNetwork, null == W ? void 0 : W.providerPayload.Last4Digits, null == W ? void 0 : W.providerPayload.ExpMonth, null == W ? void 0 : W.providerPayload.ExpYear, null == W ? void 0 : W.id]), (0, B.useEffect)(function() {
                        var e;
                        (0, tB.fireEvent)(uX), (e = tH.authenticatedUser.id, tj(function() {
                            var t, n, r, i, a;
                            return tU(this, function(o) {
                                switch (o.label) {
                                    case 0:
                                        t = rE.url.getUserPremiumSubscription(e), o.label = 1;
                                    case 1:
                                        return o.trys.push([1, 3, , 4]), [4, tF.httpService.get(t)];
                                    case 2:
                                        return r = (n = o.sent()).data.price ? {
                                            amount: n.data.price.amount,
                                            currencyCode: n.data.price.currency.currencyCode
                                        } : null, [2, {
                                            premiumFeatureId: (i = n.data.subscriptionProductModel).premiumFeatureId,
                                            robuxStipendAmount: i.robuxStipendAmount,
                                            expiration: new Date(i.expiration),
                                            renewal: new Date(i.renewal),
                                            created: new Date(i.created),
                                            purchasePlatform: i.purchasePlatform,
                                            name: i.subscriptionName,
                                            price: r,
                                            subscriptionProviderName: "Roblox",
                                            subscriptionTargetKey: "PRM-".concat(i.premiumFeatureId),
                                            showLowBalanceNotification: !1,
                                            paymentProfileId: ""
                                        }];
                                    case 3:
                                        if (404 === (a = o.sent()).status) return [2, null];
                                        throw a;
                                    case 4:
                                        return [2]
                                }
                            })
                        })()).then(function(e) {
                            null === e ? (0, tB.fireEvent)(uj) : (0, tB.fireEvent)(uQ), n(e), O && N(e)
                        }).catch(function() {
                            (0, tB.fireEvent)(uZ), eT.warning(x("MessageUnknownError"))
                        })
                    }, [O, eT, x]), (0, B.useEffect)(function() {
                        Promise.all([r7(new Date).then(function(e) {
                            var t, n, r, i, a, o, s, u, c, l = e.filter(function(e) {
                                    return e.subscriptionTargetKey.startsWith("EXP")
                                }),
                                d = e.filter(function(e) {
                                    return e.subscriptionTargetKey.startsWith("RBP") || e.subscriptionTargetKey.startsWith("CUR") || e.subscriptionTargetKey.startsWith("RBX")
                                }),
                                p = e.find(function(e) {
                                    return e.subscriptionTargetKey.startsWith("PRM")
                                });
                            return p && (V(null != (t = p.showLowBalanceNotification) && t), z(p.paymentProvider), X({
                                id: p.paymentProfileId,
                                providerPayload: {
                                    CardNetwork: null != (n = null == (o = p.cardInfo) ? void 0 : o.cardNetwork) ? n : "",
                                    Last4Digits: null != (r = null == (s = p.cardInfo) ? void 0 : s.last4Digits) ? r : "",
                                    ExpMonth: null != (i = null == (u = p.cardInfo) ? void 0 : u.expMonth) ? i : 0,
                                    ExpYear: null != (a = null == (c = p.cardInfo) ? void 0 : c.expYear) ? a : 0
                                }
                            })), {
                                devSubs: l,
                                v1RobloxOwnedSubs: d
                            }
                        }), Promise.all([r9(n2), r9(n1), r9(n4)]).then(function(e) {
                            var t, n, r, i, a, o = Z(e, 3),
                                s = o[0],
                                u = o[1],
                                c = o[2],
                                l = null == (t = s[0]) ? void 0 : t.productInfo,
                                p = null == l || null == (r = l.productTypeDetails) || null == (n = r.robloxSubscriptionProductDetails) ? void 0 : n.featureConfig;
                            l && p && d({
                                featureConfig: p,
                                periodType: l.periodType
                            });
                            var f = null == (a = s[0]) || null == (i = a.productKey) ? void 0 : i.id;
                            return f && tj(function() {
                                var e, t;
                                return tU(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return n.trys.push([0, 2, , 3]), [4, r8.subscriptionsV2ListAvailableSubscriptionProducts({
                                                productType: n2,
                                                includePurchased: !0,
                                                grantType: "FaeFreeTrial"
                                            })];
                                        case 1:
                                            return [2, null != (e = null == (t = n.sent().products.find(function(e) {
                                                return e.periodType === n7
                                            })) ? void 0 : t.productKey.id) ? e : null];
                                        case 2:
                                            return n.sent(), [2, null];
                                        case 3:
                                            return [2]
                                    }
                                })
                            })().then(function(e) {
                                return h(e === f)
                            }).catch(function() {
                                return h(!1)
                            }), ec(s.map(io)).concat(ec(u.map(io)), ec(c.map(io)))
                        })]).then(function(e) {
                            var t = Z(e, 2),
                                n = t[0],
                                r = n.devSubs,
                                i = n.v1RobloxOwnedSubs,
                                o = t[1],
                                s = new Set(o.map(function(e) {
                                    return e.subscriptionTargetKey
                                })),
                                u = i.filter(function(e) {
                                    return !s.has(e.subscriptionTargetKey)
                                });
                            a(ec(r).concat(ec(o), ec(u)))
                        }).catch(function() {
                            eT.warning(x("MessageUnknownError"))
                        })
                    }, [eT, x]), (0, B.useEffect)(function() {
                        var e = i.map(function(e) {
                                return {
                                    type: rf.SUBSCRIPTION,
                                    subscription: e,
                                    privateServer: null,
                                    name: e.name,
                                    providerName: e.subscriptionProviderName
                                }
                            }),
                            t = eR.map(function(e) {
                                return {
                                    type: rf.PRIVATE_SERVER,
                                    subscription: null,
                                    privateServer: e,
                                    name: e.name,
                                    providerName: e.universeName
                                }
                            });
                        u(ec(e).concat(ec(t)).sort(function(e, t) {
                            if (e.type === rf.SUBSCRIPTION && t.type === rf.PRIVATE_SERVER) return -1;
                            if (e.type === rf.PRIVATE_SERVER && t.type === rf.SUBSCRIPTION) return 1;
                            var n = e.providerName.localeCompare(t.providerName);
                            return 0 !== n ? n : e.name.localeCompare(t.name)
                        }))
                    }, [i, eR]), (0, B.useEffect)(function() {
                        tj(function() {
                            var e;
                            return tU(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return e = rE.url.getUserCreditBalance(), [4, tF.httpService.get(e)];
                                    case 1:
                                        return [2, t.sent().data]
                                }
                            })
                        })().then(function(e) {
                            null != e && b(e)
                        }).catch(function(e) {
                            e.status !== tF.httpResponseCodes.notFound && eT.warning(x("MessageUnknownError"))
                        })
                    }, [eT, x]);
                    var eO = Z((0, B.useState)(function() {
                            return new Set
                        }), 2),
                        eL = eO[0],
                        ej = eO[1];
                    (0, B.useEffect)(function() {
                        var e = Date.now(),
                            t = !1,
                            n = i.map(function(n) {
                                if (n.productType !== n2 || n.paymentProvider !== rb.CREDITBALANCE || !n.price || n.price.amount <= 0 || 0 >= n.renewal.getTime()) return n;
                                var r, i = e >= n.renewal.getTime() - 6048e5 && v.currencyCode === n.price.currencyCode && v.creditBalance < n.price.amount && !eL.has(n.subscriptionTargetKey);
                                return (null != (r = n.showLowBalanceNotification) && r) === i ? n : (t = !0, J(Y({}, n), {
                                    showLowBalanceNotification: i
                                }))
                            });
                        t && a(n)
                    }, [i, v, eL]), (0, B.useEffect)(function() {
                        if (em && ep) {
                            var e = Date.now(),
                                t = !1,
                                n = function() {
                                    return tj(function() {
                                        return tU(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return [4, tj(function() {
                                                        var e, t, n, r, i, o;
                                                        return tU(this, function(s) {
                                                            switch (s.label) {
                                                                case 0:
                                                                    return [4, Promise.all([r7(new Date).then(function(e) {
                                                                        return e.filter(function(e) {
                                                                            return e.subscriptionTargetKey.startsWith("EXP")
                                                                        })
                                                                    }), Promise.all([r9(n2), r9(n1), r9("RobuxSubscription")])])];
                                                                case 1:
                                                                    return t = (e = Z.apply(void 0, [s.sent(), 2]))[0], r = (n = Z(e[1], 3))[0], i = n[1], o = n[2], a(ec(ec(t).concat(ec(r.map(io)))).concat(ec(i.map(io)), ec(o.map(io)))), [4, eC.invalidateQueries({
                                                                        queryKey: dU()
                                                                    })];
                                                                case 2:
                                                                    return s.sent(), [2]
                                                            }
                                                        })
                                                    })().catch(function() {})];
                                                case 1:
                                                    return e.sent(), ev(null), ef(null), [2]
                                            }
                                        })
                                    })()
                                },
                                r = setInterval(function() {
                                    return tj(function() {
                                        var i, a;
                                        return tU(this, function(o) {
                                            switch (o.label) {
                                                case 0:
                                                    if (t) return [2];
                                                    if (!(Date.now() - e >= 1e4)) return [3, 2];
                                                    return clearInterval(r), [4, n()];
                                                case 1:
                                                    return o.sent(), [2];
                                                case 2:
                                                    t = !0, o.label = 3;
                                                case 3:
                                                    return o.trys.push([3, 7, 8, 9]), [4, r9(n2)];
                                                case 4:
                                                    if (!(i = o.sent().map(io).find(function(e) {
                                                            return e.subscriptionTargetKey === ep
                                                        }))) return [2];
                                                    switch (a = !1, em) {
                                                        case rg.CANCEL:
                                                            a = iV(i.renewal, i.expiration);
                                                            break;
                                                        case rg.RESUBSCRIBE:
                                                            a = !iV(i.renewal, i.expiration)
                                                    }
                                                    if (!a) return [3, 6];
                                                    return clearInterval(r), [4, n()];
                                                case 5:
                                                    o.sent(), o.label = 6;
                                                case 6:
                                                    return [3, 9];
                                                case 7:
                                                    return o.sent(), [3, 9];
                                                case 8:
                                                    return t = !1, [7];
                                                case 9:
                                                    return [2]
                                            }
                                        })
                                    })()
                                }, 500);
                            return function() {
                                return clearInterval(r)
                            }
                        }
                    }, [em, ep, eC]);
                    var eU = (0, B.useCallback)(function(e, t) {
                            N(e), L(t), t || uL(u_.VIEW_ACTIVE, e)
                        }, []),
                        eB = (0, B.useCallback)(function(e) {
                            M(e)
                        }, []),
                        eH = function() {
                            if (k) {
                                D(!1), window.history.back();
                                return
                            }
                            N(null), M(null), L(!1), eP.push("#!/subscriptions")
                        },
                        eF = function(e, r, o) {
                            if (e && t && r) {
                                var s = J(Y({}, t), {
                                    expiration: t.renewal,
                                    renewal: new Date(0)
                                });
                                n(s), C && O && C.subscriptionTargetKey === o && N(s)
                            }
                            if (e && t && !r) {
                                var u = J(Y({}, t), {
                                    renewal: t.expiration
                                });
                                n(u), C && O && C.subscriptionTargetKey === o && N(u)
                            }
                            var c = ec(i),
                                l = c.find(function(e) {
                                    return e.subscriptionTargetKey === o
                                });
                            !e && r && l && (l.expiration = l.renewal, l.renewal = new Date(0), a(c), l.productType === n2 ? (N(null), eP.push("#!/subscriptions"), ef(o), ev(rg.CANCEL)) : C && !O && C.subscriptionTargetKey === o && N(l)), e || r || !l || (l.renewal = l.expiration, a(c), l.productType === n2 && (ef(o), ev(rg.RESUBSCRIBE)), C && !O && C.subscriptionTargetKey === o && N(l))
                        },
                        eV = function(e) {
                            e && ej(function(t) {
                                return new Set(t).add(e)
                            });
                            var t = ec(i),
                                n = t.find(function(t) {
                                    return t.subscriptionTargetKey === e
                                });
                            n && (n.showLowBalanceNotification = !1, a(t)), C && C.subscriptionTargetKey === e && N(J(Y({}, C), {
                                showLowBalanceNotification: !1
                            }))
                        },
                        eG = function(e, n) {
                            if (e.startsWith("PRM") && t) return void e_(J(Y({}, t), {
                                cardInfo: {
                                    cardNetwork: n.providerPayload.CardNetwork,
                                    last4Digits: n.providerPayload.Last4Digits,
                                    expMonth: n.providerPayload.ExpMonth,
                                    expYear: n.providerPayload.ExpYear
                                },
                                paymentProfileId: n.id
                            }));
                            var r = ec(i).find(function(t) {
                                return t.subscriptionTargetKey === e
                            });
                            r && (r.cardInfo = {
                                cardNetwork: n.providerPayload.CardNetwork,
                                last4Digits: n.providerPayload.Last4Digits,
                                expMonth: n.providerPayload.ExpMonth,
                                expYear: n.providerPayload.ExpYear
                            }, r.paymentProfileId = n.id), C && r && C.subscriptionTargetKey === e && N(J(Y({}, C), {
                                cardInfo: r.cardInfo
                            }))
                        },
                        eq = function(e, n, r, i) {
                            var a = J(Y({}, n), {
                                providerPayload: J(Y({}, n.providerPayload), {
                                    ExpMonth: r,
                                    ExpYear: i
                                })
                            });
                            (ee(ec($.filter(function(e) {
                                return e.id !== n.id
                            })).concat([a])), e.startsWith("PRM") && t) ? e_(J(Y({}, t), {
                                cardInfo: {
                                    cardNetwork: a.providerPayload.CardNetwork,
                                    last4Digits: a.providerPayload.Last4Digits,
                                    expMonth: a.providerPayload.ExpMonth,
                                    expYear: a.providerPayload.ExpYear
                                },
                                paymentProfileId: n.id
                            })): C && C.subscriptionTargetKey === e && N(J(Y({}, C), {
                                cardInfo: {
                                    cardNetwork: a.providerPayload.CardNetwork,
                                    last4Digits: a.providerPayload.Last4Digits,
                                    expMonth: a.providerPayload.ExpMonth,
                                    expYear: a.providerPayload.ExpYear
                                }
                            }))
                        },
                        ez = !t || t.expiration < new Date,
                        eY = (0, U.jsxs)(H().Fragment, {
                            children: [(0, U.jsx)("h3", {
                                className: "subscription-count font-header-2",
                                children: x("Heading.Subscriptions.Active", {
                                    activeNumber: s.length + +!!t
                                })
                            }), (0, U.jsx)(i9, {
                                premiumSubscription: ez ? null : t,
                                subscriptionList: s,
                                emptyText: x("Description.Subscriptions.NoActive"),
                                onSelectSubscription: eU,
                                onSelectPrivateServer: eB,
                                resultsPerPage: 10,
                                currentPage: y,
                                onChangePage: w,
                                isPriceLoading: null != em
                            })]
                        });
                    return (0, U.jsxs)("div", {
                        className: "subscription-management-container",
                        children: [(0, U.jsx)("h2", {
                            className: "subscription-title",
                            children: x("Heading.Tab.Subscriptions")
                        }), function() {
                            if (R) return (0, U.jsx)(dL, {
                                privateServer: R,
                                onBack: eH
                            });
                            if (C) {
                                var e;
                                return (0, U.jsxs)(B.Fragment, {
                                    children: [(0, U.jsx)(c$, {
                                        subscription: C,
                                        isPremium: O,
                                        creditBalance: v,
                                        onStatusChange: eF,
                                        onNotificationDismiss: eV,
                                        onBack: eH,
                                        subscriptionMetadata: P,
                                        blackbirdProductInfo: l,
                                        isFaeFreeTrial: f,
                                        onEditPaymentMethodClick: function() {
                                            void 0 !== iH($, C.paymentProfileId, C.cardInfo) && eE(C)
                                        }
                                    }), C.paymentProvider === rb.STRIPE && "" !== C.paymentProfileId && void 0 !== iH($, C.paymentProfileId, C.cardInfo) && eu && (0, U.jsx)(c4, {
                                        children: (0, U.jsx)(dC, {
                                            subscriptionId: C.subscriptionTargetKey,
                                            isUserUnder18: en && !ea,
                                            paymentProfiles: $,
                                            isOpen: eg,
                                            subscription: C,
                                            onClose: ew,
                                            onSave: function(e) {
                                                eG(C.subscriptionTargetKey, e)
                                            },
                                            onPaymentProfileExpirationUpdate: function(e, t, n) {
                                                return eq(C.subscriptionTargetKey, e, t, n)
                                            },
                                            fetchSavedPaymentProfiles: eM,
                                            defaultPaymentProfile: null != (e = iH($, C.paymentProfileId, C.cardInfo)) ? e : {
                                                providerPayload: {
                                                    CardNetwork: "",
                                                    Last4Digits: "",
                                                    ExpMonth: 0,
                                                    ExpYear: 0
                                                },
                                                id: ""
                                            }
                                        })
                                    })]
                                })
                            }
                            return null
                        }() || eY, (0, U.jsx)("p", {
                            className: "subscription-help-text small text",
                            dangerouslySetInnerHTML: {
                                __html: x("Label.SubscriptionsHelpWithLink", {
                                    aTagStartWithHref: "<a href=",
                                    subscriptionsHelpPagesLink: '"'.concat("https://help.roblox.com/hc/sections/20316062241172", '"'),
                                    hrefEnd: ' class="text-link">',
                                    aTagEnd: "</a>"
                                })
                            }
                        }), (0, U.jsx)(ex, {})]
                    })
                },
                dG = function(e) {
                    var t = e.children,
                        n = Z((0, ic.createSystemFeedback)(), 2),
                        r = n[0],
                        i = n[1];
                    return (0, U.jsx)(uk.Provider, {
                        value: {
                            SystemFeedback: r,
                            systemFeedbackService: i
                        },
                        children: t
                    })
                },
                dq = function() {
                    var e = (0, tD.useTheme)();
                    return (0, U.jsx)(tM.UIThemeProvider, {
                        theme: "dark" === e ? "foundation-dark" : "foundation-light",
                        cssBaselineMode: "disabled",
                        children: (0, U.jsx)(tR.QueryClientProvider, {
                            client: t_.queryClient,
                            children: (0, U.jsx)(tD.TranslationProvider, {
                                config: tO,
                                children: (0, U.jsx)(dG, {
                                    children: (0, U.jsx)(tA.BrowserRouter, {
                                        children: (0, U.jsx)(dV, {})
                                    })
                                })
                            })
                        })
                    })
                },
                dz = ["Feature.RobloxSubscription"];
            Object.assign(q(), {
                SubscriptionManagement: {
                    renderComponent: function(e) {
                        var t = document.getElementById(e);
                        return null !== t && ((0, F.unmountComponentAtNode)(t), (0, F.render)((0, U.jsx)(tk, {
                            namespaces: dz,
                            children: (0, U.jsx)(dq, {})
                        }), t), !0)
                    }
                }
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "SubscriptionManagement");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/subscriptionManagement-135e67c8d5934aee.js.map