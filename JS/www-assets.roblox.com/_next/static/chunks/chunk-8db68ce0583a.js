;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "f1ea0e62-9d0e-b702-614d-4dc92ee4a8b0")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 603134, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(865581),
        n = e.i(432464),
        r = e.i(910030),
        i = e.i(391855),
        l = e.i(778579),
        s = e.i(981498);
    let o = (0, a.default)(() => e.A(599449).then(e => (e.setChatEventSender(l.sendEventWithTarget), (0, s.trackAppShellCounter)("ChatLoad", {
            outcome: "loaded"
        }), e), e => {
            throw (0, s.trackAppShellCounter)("ChatLoad", {
                outcome: "failed"
            }), e
        }), {
            loadableGenerated: {
                modules: [427118]
            },
            ssr: !1,
            loading: () => null
        }),
        c = new r.QueryClient({
            defaultOptions: {
                queries: {
                    retry: !1,
                    refetchOnMount: !1,
                    refetchOnWindowFocus: !1,
                    refetchOnReconnect: !1
                }
            }
        });
    e.s(["default", 0, function(e) {
        let {
            showPlayButton: a
        } = e;
        return (0, t.jsx)(n.ErrorBoundary, {
            onError: () => {
                (0, s.trackAppShellCounter)("ChatLoad", {
                    outcome: "crashed"
                })
            },
            children: (0, t.jsx)(i.QueryClientProvider, {
                client: c,
                children: (0, t.jsx)(o, {
                    showPlayButton: a
                })
            })
        })
    }])
}, 275318, e => {
    "use strict";
    var t = e.i(371847),
        a = e.i(519003);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            console.log(`
      _______      _________      _____       ______     _
     / _____ \\    |____ ____|    / ___ \\     | ____ \\   | |
    / /     \\_\\       | |       / /   \\ \\    | |   \\ \\  | |
    | |               | |      / /     \\ \\   | |   | |  | |
    \\ \\______         | |      | |     | |   | |___/ /  | |
     \\______ \\        | |      | |     | |   |  ____/   | |
            \\ \\       | |      | |     | |   | |        | |
     _      | |       | |      \\ \\     / /   | |        |_|
    \\ \\_____/ /       | |       \\ \\___/ /    | |         _
     \\_______/        |_|        \\_____/     |_|        |_|

     Keep your account safe! Do not send any information from
     here to anyone or paste any text here.

     If someone is asking you to copy or paste text here then
     you're giving someone access to your account, your gear,
     and your Robux.

     To learn more about keeping your account safe you can go to

     ${(0,a.getPageBaseUrls)().wwwRoblox.withPath("/info/account-safety").toString()}
    `)
        }, []), null
    }])
}, 336716, e => {
    "use strict";
    var t = e.i(646424),
        a = e.i(519003),
        n = e.i(686790);
    e.i(350223);
    var r = e.i(874296);
    let i = r.object({
            cookieName: r.string(),
            description: r.catch(r.literal([null, "Description.RBXIDCHECK", "Description.ROBLOSECURITY", "Description.GuestData", "Description.RBXEventTrackerV2", "Description.RBXImageCache", "Description.RbxWasmDeviceProbe", "Description.RBXcp", "Description._cfduid", "Description.HelpCenterSession", "Description.IclVisitorLangJs", "Description.HasGmid", "Description.RbxIp2", "Description.RbxAssetCaching", "Description.RbxIxpSettings", "Description.RbxUserSettings", "Description.WpmlBrowserRedirectTest", "Description.CookieT", "Description.RBXViralAcquisition", "Description.RBXSource", "Description.RBXSessionTracking"]), null)
        }),
        l = r.object({
            ShouldDisplayCookieBannerV3: r.boolean(),
            NonEssentialCookieList: r.array(r.string()),
            EssentialCookieList: r.array(i),
            RestrictNonEssentialTrackingConsent: r.catch(r.optional(r.boolean()), void 0)
        });
    e.s(["getCookiePolicy", 0, () => t.get((0, a.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/cookie-policy"), l, {
        credentials: "include"
    }).inspect(e => {
        (0, n.setTrackingRestriction)(e.RestrictNonEssentialTrackingConsent)
    })], 336716)
}, 809094, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(708923),
        r = e.i(545819),
        i = e.i(784859),
        l = e.i(336716),
        s = e.i(686790),
        o = e.i(865581),
        c = e.i(69134),
        d = e.i(801827),
        u = e.i(536982),
        m = e.i(690255);
    let g = (0, o.default)(() => e.A(31611), {
            loadableGenerated: {
                modules: [358424]
            }
        }),
        p = "{privacyPolicyLink}";

    function f(e) {
        let {
            cookiePolicy: n,
            onClose: r
        } = e, [i, l] = (0, a.useState)(!1), {
            wwwRoblox: o
        } = (0, u.usePageBaseUrls)(), f = (0, d.useTranslations)("Feature.Tracking"), h = (0, d.useTranslations)("CommonUI.Controls"), I = f("Description.CookieBannerContent", {
            privacyPolicyLink: p
        }), v = I.indexOf(p), A = e => {
            (0, s.setUserConsent)(e, n.NonEssentialCookieList), r()
        };
        return (0, t.jsxs)("div", {
            className: "sticky bottom-[0] [z-index:1] bg-surface-100",
            children: [(0, t.jsxs)("div", {
                className: "flex flex-col gap-small padding-large",
                children: [(0, t.jsxs)("p", {
                    className: "text-body-medium content-default",
                    children: [I.substring(0, v), (0, t.jsx)(m.Link, {
                        href: o.withPath("/info/privacy"),
                        target: "_blank",
                        rel: "noreferrer",
                        className: "content-link",
                        children: f("Description.PrivacyPolicy")
                    }), I.substring(v + p.length)]
                }), (0, t.jsxs)("div", {
                    className: "flex justify-between",
                    children: [(0, t.jsx)(c.Button, {
                        variant: "Link",
                        onClick: () => {
                            l(!0)
                        },
                        children: f("Action.SetCookieOptions")
                    }), (0, t.jsxs)("div", {
                        className: "flex gap-large",
                        children: [(0, t.jsx)(c.Button, {
                            variant: "Standard",
                            onClick: () => {
                                A([])
                            },
                            children: h("Action.DeclineAll")
                        }), (0, t.jsx)(c.Button, {
                            variant: "Emphasis",
                            onClick: () => {
                                A(n.NonEssentialCookieList)
                            },
                            children: h("Action.AcceptAll")
                        })]
                    })]
                })]
            }), i ? (0, t.jsx)(g, {
                cookiePolicy: n,
                onSubmit: () => {
                    r()
                },
                onClose: () => {
                    l(!1)
                }
            }) : null]
        })
    }
    e.s(["default", 0, function() {
        let e = (0, a.useRef)(() => i.isClient ? r.get("RBXcb") : null),
            o = !!e.current()?.value,
            {
                data: c,
                isLoading: d
            } = (0, n.useQuery)({
                queryKey: ["cookie-policy"],
                queryFn: () => (0, l.getCookiePolicy)().getOrThrow(),
                enabled: !o,
                staleTime: 1 / 0
            }),
            [u, m] = (0, a.useState)(!1),
            g = c?.ShouldDisplayCookieBannerV3 && c.EssentialCookieList.length > 0,
            p = !o && !d && !g;
        return (0, a.useEffect)(() => {
            p && null != c && (0, s.setUserConsent)(c.NonEssentialCookieList, c.NonEssentialCookieList)
        }, [p, c]), o || !g || u ? null : (0, t.jsx)(f, {
            cookiePolicy: c,
            onClose: () => {
                m(!0)
            }
        })
    }], 809094)
}, 963157, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(69134),
        r = e.i(341950),
        i = e.i(219617),
        l = e.i(7312),
        s = e.i(959491),
        o = e.i(424333),
        c = e.i(655010),
        d = e.i(468396),
        u = e.i(7284);
    let m = {
            XSmall: "padding-x-small",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-medium"
        },
        g = {
            XSmall: "gap-x-xsmall",
            Small: "gap-x-small",
            Medium: "gap-x-small",
            Large: "gap-x-small"
        },
        p = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        },
        f = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        h = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        I = {
            XSmall: ["text-body-small", "placeholder:text-body-small"],
            Small: ["text-body-small", "placeholder:text-body-small"],
            Medium: ["text-body-medium", "placeholder:text-body-medium"],
            Large: ["text-body-large", "placeholder:text-body-large"]
        },
        v = (0, a.forwardRef)((e, t) => {
            let {
                label: n,
                labelTooltip: r,
                leadingIconName: i,
                trailingIconName: v,
                leadingIconNode: A,
                trailingIconNode: E,
                hasError: y,
                error: b,
                helperText: C,
                size: w,
                variant: x = "Standard",
                isRequired: P,
                isDisabled: S,
                className: T,
                style: _,
                inputContainerClassName: N,
                inputContainerClassStyle: R,
                id: D,
                ...L
            } = e, k = (0, o.default)(), F = D || k, B = `${F}-description`, U = w ?? "Large", j = y || !!b, V = b || C, O = (0, a.useMemo)(() => i ? a.default.createElement(s.Icon, {
                name: i,
                size: U,
                className: "content-emphasis",
                "data-testid": "text-input-leading-icon"
            }) : A, [i, A, U]), G = (0, a.useMemo)(() => v ? a.default.createElement(s.Icon, {
                name: v,
                size: U,
                className: "content-emphasis",
                "data-testid": "text-input-trailing-icon"
            }) : E, [U, v, E]), $ = n ? a.default.createElement("label", {
                htmlFor: F,
                className: (0, u.default)(h[U], "content-emphasis")
            }, n, P && a.default.createElement(a.default.Fragment, null, " ", a.default.createElement("span", {
                className: "content-default"
            }, "*"))) : null;
            return a.default.createElement("div", {
                "data-testid": "text-input-wrapper",
                className: (0, u.default)(`flex width-full flex-col gap-small ${T}`, {
                    [l.disabledOpacity]: S
                }),
                style: _
            }, $ && (r ? a.default.createElement("div", {
                className: "flex items-center gap-xsmall"
            }, $, a.default.createElement(c.LabelTooltip, r)) : $), a.default.createElement("div", {
                "data-testid": "text-input-container",
                className: (0, u.default)("foundation-web-input flex items-center width-full", d.INPUT_STROKE_BY_VARIANT[x], d.INPUT_BACKGROUND_BY_VARIANT[x], N, p[U], f[U], m[U], g[U], j ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                style: R
            }, O, a.default.createElement("input", {
                type: "text",
                id: F,
                ref: t,
                className: (0, u.default)("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", I[U]),
                style: {
                    appearance: "none"
                },
                "aria-invalid": j,
                "aria-describedby": V ? B : void 0,
                required: P,
                ...L,
                disabled: S
            }), G), V && a.default.createElement("span", {
                id: B,
                className: (0, u.default)("text-caption-small", {
                    "content-system-alert": j,
                    "content-default": !j
                })
            }, V))
        });
    v.displayName = "TextInput";
    let A = "configurewebapps:overrideschanged",
        E = e => {
            let {
                fields: l
            } = e, s = (0, a.useCallback)(() => l.map(e => e.read()), [l]), [o, c] = (0, a.useState)(s), [d, u] = (0, a.useState)(o), [m, g] = (0, a.useState)(!1), p = o.some(e => "" !== e), f = (0, a.useRef)(o);
            f.current = o;
            let h = (0, a.useCallback)(() => {
                let e = s(),
                    t = f.current;
                e.every((e, a) => e === t[a]) || (u(a => a.map((a, n) => a === t[n] ? e[n] ?? "" : a)), c(e), g(!0))
            }, [s]);
            (0, a.useEffect)(() => (window.addEventListener(A, h), () => {
                window.removeEventListener(A, h)
            }), [h]);
            let I = (e, t) => {
                    let a = l[e];
                    if (null == a) return;
                    a.write(t), g(!0);
                    let n = a.read(),
                        r = t => t.map((t, a) => a === e ? n : t);
                    c(r), u(r)
                },
                E = l.map((e, t) => m || !o[t] ? null : e.warning?.(o[t]) ?? null),
                y = l.map((e, t) => o[t] ? `${e.summaryLabel}: ${o[t]}${E[t]?" (not served)":""}` : "").filter(Boolean).join(" · ");
            return (0, t.jsx)("div", {
                className: "env-overrides-overlay flex bg-surface-100 radius-medium",
                children: (0, t.jsxs)(i.Popover, {
                    onOpenChange: e => {
                        e && h()
                    },
                    children: [(0, t.jsx)(i.PopoverTrigger, {
                        asChild: !0,
                        children: (0, t.jsx)(n.Button, {
                            size: "Small",
                            variant: p ? "Alert" : "Standard",
                            icon: p ? "icon-filled-triangle-exclamation" : "icon-regular-gear",
                            children: p ? y : "env"
                        })
                    }), (0, t.jsxs)(i.PopoverContent, {
                        side: "top",
                        align: "start",
                        ariaLabel: "Environment overrides",
                        className: "env-overrides-overlay-panel bg-surface-100 stroke-standard stroke-default radius-medium padding-medium shadow-transient-high flex flex-col gap-medium",
                        children: [(0, t.jsxs)("div", {
                            className: "flex items-center justify-between gap-medium",
                            children: [(0, t.jsx)("span", {
                                className: "text-title-small",
                                children: "Environment overrides"
                            }), (0, t.jsx)(i.PopoverClose, {
                                asChild: !0,
                                children: (0, t.jsx)(r.IconButton, {
                                    icon: "icon-regular-x",
                                    ariaLabel: "Close",
                                    size: "Small",
                                    variant: "Utility"
                                })
                            })]
                        }), l.map((e, a) => (0, t.jsxs)("div", {
                            className: "flex flex-col gap-xsmall",
                            children: [(0, t.jsx)(v, {
                                label: e.label,
                                helperText: `current: ${""===o[a]?e.emptyText:o[a]??""}`,
                                size: "Small",
                                placeholder: e.placeholder,
                                value: d[a] ?? "",
                                onChange: e => {
                                    let {
                                        value: t
                                    } = e.target;
                                    u(e => e.map((e, n) => n === a ? t : e))
                                }
                            }), E[a] && (0, t.jsx)("span", {
                                role: "alert",
                                className: "text-caption-medium content-system-alert",
                                children: E[a]
                            }), (0, t.jsxs)("div", {
                                className: "flex gap-small",
                                children: [(0, t.jsx)(n.Button, {
                                    size: "Small",
                                    variant: "Emphasis",
                                    onClick: () => {
                                        I(a, d[a] ?? "")
                                    },
                                    children: "Set"
                                }), (0, t.jsx)(n.Button, {
                                    size: "Small",
                                    variant: "Standard",
                                    onClick: () => {
                                        I(a, "")
                                    },
                                    children: "Clear"
                                })]
                            })]
                        }, e.label)), m && (0, t.jsx)(n.Button, {
                            className: "width-full",
                            size: "Small",
                            variant: "Alert",
                            onClick: () => {
                                window.location.reload()
                            },
                            children: "Reload to apply"
                        })]
                    })]
                })
            })
        };
    var y = e.i(357355),
        b = e.i(586588),
        C = e.i(940311);
    let w = "mrrouter-env",
        x = /^(\d+)-/,
        P = /@(\d+)-/,
        S = {
            label: "MrRouter env",
            summaryLabel: "env",
            placeholder: "e.g. 19563-website-ne",
            emptyText: "default routing",
            read: C.getMrRouterEnvName,
            write: e => {
                (0, C.setMrRouterEnvName)(e), window.dispatchEvent(new Event(A))
            },
            warning: e => {
                let t = x.exec(e)?.[1],
                    a = y.document?.getElementById("rbx-sentry-config")?.dataset.release;
                return null == t || null == a || "" === a || P.exec(a)?.[1] === t ? null : `This page came from ${a}, not ${e}. The env may be missing, expired, or still deploying.`
            }
        },
        T = [S];
    e.s(["default", 0, function() {
        let [e, n] = (0, a.useState)(!1);
        return (0, a.useEffect)(() => {
            var e;
            let t, a, r;
            (null == (r = null == y.window ? null : (e = y.window.location.href, t = b.AnyUrl.parse(e).getOrNull(), a = t?.searchParams.get(w), null == t || null == a ? null : ((0, C.setMrRouterEnvName)(a.trim()), t.withSearchParams(t.searchParams.copyAndDelete(w)).toString()))) || (y.window?.location.replace(r), 0)) && (window.MrRouter = {
                getEnvName: C.getMrRouterEnvName,
                setEnvName: e => {
                    S.write(e ?? "")
                }
            }, n(!("Cypress" in window)))
        }, []), e ? (0, t.jsx)(E, {
            fields: T
        }) : null
    }], 963157)
}, 310119, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(708923),
        n = e.i(371847);
    let r = (0, e.i(865581).default)(() => e.A(389897), {
        loadableGenerated: {
            modules: [63400]
        }
    });

    function i(e) {
        let {
            userId: a,
            children: i
        } = e, [l, s] = (0, n.useState)(!1);
        return (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("button", {
                type: "button",
                className: "flex items-center gap-xsmall hover:content-emphasis",
                onClick: () => {
                    s(!0)
                },
                children: i
            }), l && (0, t.jsx)(r, {
                userId: a,
                onClose: () => {
                    s(!1)
                }
            })]
        })
    }
    var l = e.i(536982),
        s = e.i(690255),
        o = e.i(931243),
        c = e.i(801827);
    let d = {
        src: e.i(407175).default,
        width: 60,
        height: 29,
        blurWidth: 8,
        blurHeight: 4,
        blurDataURL: "data:image/webp;base64,UklGRg4BAABXRUJQVlA4TAEBAAAvB8AAEM1VICICHgiwCQAAAIANAFQAAAIACgcAAAAAAAAAAABAAAAAAAAAAQEQkIBAhEgAqAMAAPBAgE0AAAAAzv8VckQCFAoAAAAAAAAAAAAAAAAAAAAAAAAAAQAAAqAACsUcoPJAAEgAAAAAzr89A0OYwYC3AWADAAAAGAAAAAAAAAAAAAAAAGAAhgwAZrYB8HsgBCcAAAAA538PAKABAAAAAAAAAAAAAAAqAABiAAAAAAAAAAAAAAAADQBAplquJLrWnfUvV1rWZwQN//F8EmmH0srZFcM7alhirvGhF8Uc0s866EDBFzY00sN3gSB5hZ6wAyW17l1BdSRju1E/GgA="
    };

    function u() {
        let e = (0, c.useTranslations)("CommonUI.Features");
        return (0, t.jsxs)(t.Fragment, {
            children: [e("Label.YourPrivacyChoices"), (0, t.jsx)(o.default, {
                src: d,
                alt: "",
                className: "width-800"
            })]
        })
    }

    function m() {
        let {
            wwwRoblox: e
        } = (0, l.usePageBaseUrls)();
        return (0, t.jsx)(s.Link, {
            href: e.withPath("/my/account").withFragment("!/privacy"),
            target: "_blank",
            rel: "noreferrer",
            className: "flex items-center gap-xsmall hover:content-emphasis",
            children: (0, t.jsx)(u, {})
        })
    }
    var g = e.i(233971);
    e.s(["default", 0, function(e) {
        let {
            userId: n
        } = e, {
            data: r
        } = (0, a.useQuery)({
            queryKey: ["isYourPrivacyChoicesModalEnabled"],
            queryFn: () => (0, g.getIsYourPrivacyChoicesModalEnabled)().getOrThrow(),
            placeholderData: !1,
            staleTime: 1 / 0
        });
        return r ? (0, t.jsx)(i, {
            userId: n,
            children: (0, t.jsx)(u, {})
        }) : (0, t.jsx)(m, {})
    }], 310119)
}, 268957, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(865581),
        r = e.i(708923),
        i = e.i(801827),
        l = e.i(336716);
    let s = (0, n.default)(() => e.A(31611), {
        loadableGenerated: {
            modules: [358424]
        }
    });
    e.s(["default", 0, function() {
        let e = (0, i.useTranslations)("Feature.Tracking"),
            {
                data: n
            } = (0, r.useQuery)({
                queryKey: ["cookie-policy"],
                queryFn: () => (0, l.getCookiePolicy)().getOrThrow(),
                staleTime: 1 / 0
            }),
            [o, c] = (0, a.useState)(!1),
            d = () => {
                c(!1)
            };
        return null != n && n.EssentialCookieList.length > 0 ? (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("button", {
                type: "button",
                onClick: () => {
                    c(!0)
                },
                className: "hover:content-emphasis",
                children: e("Heading.CookieSettings")
            }), o ? (0, t.jsx)(s, {
                cookiePolicy: n,
                onSubmit: d,
                onClose: d
            }) : null]
        }) : null
    }])
}, 547434, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(865581),
        n = e.i(931070);
    let r = e => e.toLowerCase().replace(/\/+$/u, "") || "/",
        i = new Set(["/", "/createaccount"]),
        l = new Set(["/", "/createaccount", "/giftcards"]),
        s = (0, a.default)(() => e.A(339834), {
            loadableGenerated: {
                modules: [105584]
            }
        });
    e.s(["default", 0, function(e) {
        let {
            userId: a,
            variant: o
        } = e, c = (0, n.usePath)();
        return null != a || l.has(r(c)) ? (0, t.jsx)(s, {
            userId: a,
            isSignUpOrLandingPage: i.has(r(c)),
            variant: o
        }) : null
    }], 547434)
}, 115718, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(865581),
        n = e.i(371847),
        r = e.i(652447),
        i = e.i(736536),
        l = e.i(145420);
    let s = (0, a.default)(() => e.A(802269), {
            loadableGenerated: {
                modules: [412516]
            },
            ssr: !1
        }),
        {
            ModalEvent: o
        } = i.default,
        c = e => {
            e()
        },
        d = !1,
        u = {
            mount: () => {
                d = !0, c(() => i.default.mountSearchLanding())
            },
            show: e => {
                c(() => i.default.showSearchLanding(e))
            },
            updateSessionInfo: e => {
                c(() => i.default.updateSessionInfo(e))
            }
        };
    e.s(["default", 0, function() {
        let [e, a] = (0, n.useState)(null), i = (0, n.useRef)(!1), c = (0, n.useRef)(null);
        (0, n.useEffect)(() => {
            let e = () => {
                    let e = document.getElementById("search-landing-root");
                    null === e ? (0, l.fireEvent)("SearchLandingPageMountError") : a(e)
                },
                t = e => {
                    i.current || (c.current = (e => {
                        if (!(e instanceof CustomEvent)) return null;
                        let t = e.detail;
                        return "object" == typeof t && null !== t && "sessionInfo" in t ? String(t.sessionInfo) : null
                    })(e))
                };
            return window.addEventListener(o.MountSearchLanding, e), window.addEventListener(o.ShowSearchLanding, t), d && e(), () => {
                window.removeEventListener(o.MountSearchLanding, e), window.removeEventListener(o.ShowSearchLanding, t)
            }
        }, []);
        let m = (0, n.useCallback)(() => {
            if (i.current = !0, null !== c.current) {
                let e = c.current;
                c.current = null, u.show(e)
            }
        }, []);
        return e ? (0, r.createPortal)((0, t.jsx)(s, {
            onReady: m
        }), e) : null
    }, "resetMountRequestForTests", 0, () => {
        d = !1
    }, "searchLandingCapability", 0, u])
}, 776771, e => {
    "use strict";
    let t, a;
    var n, r, i, l, s, o, c, d, u, m, g, p, f, h, I, v, A, E, y, b = e.i(809804),
        C = e.i(865581),
        w = e.i(371847),
        x = e.i(285586),
        P = e.i(708923);
    e.i(350223);
    var S = e.i(874296),
        T = e.i(646424),
        _ = e.i(552566),
        N = e.i(587541),
        R = e.i(116163),
        D = e.i(519003),
        L = e.i(380952),
        k = e.i(217827),
        F = e.i(360702),
        B = e.i(645020),
        U = e.i(932598),
        j = e.i(982249),
        V = e.i(332210),
        O = e.i(491965),
        G = e.i(887524),
        $ = e.i(431545);
    let M = (e, t) => ["trustedFriendAction", e, t?.join(",") ?? void 0],
        X = "RemoveTrustedConnection",
        K = "AddTrustedConnectionViaLink",
        W = "AddTrustedFriendDoubleOptin",
        Z = "AddTrustedFriendWithVpc",
        Q = "AcceptTrustedFriendViaLinkWithVpcRecipient",
        z = "AcceptTrustedFriendWithVpcRecipient",
        Y = "AcceptTrustedFriendViaLink",
        H = "AcceptTrustedFriend",
        q = "PendingTrustedConnection",
        J = "PendingIncomingTrustedConnection",
        ee = {
            connectedOneYear: "Label.ConnectedOneYear",
            connectedNumYears: "Label.ConnectedNumYears",
            connectedOneMonth: "Label.ConnectedOneMonth",
            connectedNumMonths: "Label.ConnectedNumMonths",
            connectedOneDay: "Label.ConnectedOneDay",
            connectedNumDays: "Label.ConnectedNumDays",
            newFriend: "Label.NewFriend",
            ageGroupLabel: "Label.AgeGroupV2",
            mutualFriends: "Label.MutualFriendsTitle",
            joinedInYear: "Label.JoinedInYear",
            notAFriend: "Description.NotAFriend",
            noMutualFriends: "Description.NoMutualFriends",
            friendRequestOriginPlayerSearch: "Label.FromSearch",
            friendRequestOriginQrCode: "Description.FromQrCode",
            friendRequestOriginPhoneContactImporter: "Description.FromContacts",
            learnMore: "LinkText.LearnMore",
            genericError: "Message.SomethingWentWrong",
            acceptedTrustedFriend: "Label.NowTrusted",
            trustedFriendRequestSent: "TrustedFriend.Toast.TrustedFriendRequestSent",
            trustedFriendLinkCopied: "TrustedFriend.Toast.LinkCopied"
        },
        et = "Friends",
        ea = "RequestReceived",
        en = "TrustedFriends",
        er = "NotFriends",
        ei = {
            [X]: en,
            [K]: er,
            [W]: et,
            [Z]: et,
            [q]: et,
            [Q]: ea,
            [z]: ea,
            [Y]: ea,
            [H]: ea,
            [J]: ea
        },
        el = "trustedFriendsOk",
        es = "sendTrustedFriendRequest",
        eo = "acceptTrustedFriend",
        ec = "acceptTrustedFriendViaLink",
        ed = "vpcUpsell",
        eu = "vpcLinkRecipientUpsell",
        em = "noop",
        eg = "addViaLinkEmpty",
        ep = {
            [X]: {
                primary: {
                    textKey: "Action.OK"
                },
                handler: el
            },
            [K]: {
                primary: {
                    textKey: "Button.AddViaLink"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: eg
            },
            [W]: {
                primary: {
                    textKey: "Action.Add"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: es
            },
            [Z]: {
                primary: {
                    textKey: "Action.Add",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: ed
            },
            [z]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: ed
            },
            [Y]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: ec
            },
            [H]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: eo
            },
            [Q]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: eu
            },
            [q]: {
                primary: {
                    textKey: "Action.Add",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: em
            },
            [J]: {
                primary: {
                    textKey: "Action.Accept",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: em
            }
        },
        ef = {
            [et]: {
                title: "TrustedFriend.Label.AddTrustedFriend",
                description: "Description.DoMoreWithTrustedFriends"
            },
            [er]: {
                title: "TrustedFriend.Label.AddTrustedFriend",
                description: "Description.DoMoreWithTrustedFriends"
            },
            [ea]: {
                title: "TrustedFriend.AddBack.Header",
                description: "TrustedFriends.InfoLabel.FriendsRename"
            },
            ShareLinkReceiver: {
                title: "TrustedFriend.AddBack.Header",
                description: "TrustedFriends.InfoLabel.FriendsRename"
            },
            [en]: {
                title: "TrustedFriend.Info.Modal.Header",
                description: "Description.YouCanDoMoreWithTrustedFriends"
            }
        };
    var eh = e.i(391855);
    let eI = (0, w.createContext)(null),
        ev = () => {
            let e = (0, w.useContext)(eI);
            if (null == e) throw Error("TrustedFriendsModal needs a TrustedFriendsModalHostContext provider");
            return e
        };
    var eA = e.i(245837),
        eE = e.i(10224);
    let ey = () => `${eA.default.friendsApi}/v1`,
        eb = () => ({
            retryable: !0,
            withCredentials: !0
        });
    async function eC(e) {
        let t = {
                url: `${ey()}/users/${e}/accept-trusted-friend-request`,
                ...eb()
            },
            {
                data: a
            } = await eE.post(t, {});
        return a
    }
    async function ew(e, t) {
        let a = t ? `?source=${encodeURIComponent(t)}` : "",
            n = {
                url: `${ey()}/users/${e}/send-trusted-friend-request${a}`,
                ...eb()
            },
            {
                data: r
            } = await eE.post(n, {});
        return r
    }
    async function ex(e, t) {
        let a = {
                url: `${ey()}/users/${e}/validate-trusted-friend-link`,
                ...eb()
            },
            {
                data: n
            } = await eE.post(a, {
                Tokens: t
            });
        return n
    }
    async function eP(e, t) {
        let a = {
                url: `${ey()}/users/${e}/add-trusted-friend-from-link`,
                ...eb()
            },
            {
                data: n
            } = await eE.post(a, {
                Tokens: t
            });
        return n
    }
    async function eS(e) {
        let t = {
                url: `${ey()}/users/${e}/create-trusted-friend-link`,
                ...eb()
            },
            {
                data: a
            } = await eE.post(t, {});
        return a
    }
    async function eT(e, t) {
        let a = t?.friendRequestToken && Array.isArray(t.friendRequestToken) ? t.friendRequestToken.join(",") : void 0,
            n = {
                url: `${eA.default.apiGatewayUrl}/profile-platform-api/v1/profiles/get`,
                ...eb()
            },
            {
                data: r
            } = await eE.post(n, {
                profileType: "User",
                profileId: e,
                components: [{
                    component: "TrustedFriendActions",
                    context: a
                }]
            });
        return r.components?.TrustedFriendActions?.action
    }
    async function e_(e) {
        if ("u" > typeof ClipboardItem && "function" == typeof navigator.clipboard.write) {
            let t = e.then(e => new Blob([e], {
                    type: "text/plain"
                })),
                a = new ClipboardItem({
                    "text/plain": t
                });
            await Promise.all([navigator.clipboard.write([a]), t]);
            return
        }
        await navigator.clipboard.writeText(await e)
    }
    async function eN(e, t) {
        try {
            await e({
                featureName: "TriggerTrustedFriendVPCRecourse",
                ampFeatureCheckData: [{
                    name: "targetUser",
                    type: "UserId",
                    value: String(t)
                }],
                isAsyncCall: !1,
                usePrologue: !0,
                namespace: "connection_graph_core/ConnectionGraphCore",
                ampRecourseData: {
                    targetUserId: t
                }
            })
        } catch {
            throw Error("Failed to start trusted friend VPC upsell")
        }
    }
    var eR = ((n = {})[n.Invalid = 0] = "Invalid", n[n.PlayerSearch = 1] = "PlayerSearch", n[n.InGame = 2] = "InGame", n[n.UserProfile = 3] = "UserProfile", n[n.QqContactImporter = 4] = "QqContactImporter", n[n.WeChatContactImporter = 5] = "WeChatContactImporter", n[n.QrCode = 6] = "QrCode", n[n.ProfileShare = 7] = "ProfileShare", n[n.PhoneContactImporter = 8] = "PhoneContactImporter", n[n.OffNetworkFriendLink = 9] = "OffNetworkFriendLink", n[n.FriendRecommendations = 10] = "FriendRecommendations", n),
        eD = e.i(735697);
    let eL = {
            [eR.QrCode]: {
                iconName: "icon-filled-squares-grid-qr",
                translationKey: ee.friendRequestOriginQrCode
            },
            [eR.PhoneContactImporter]: {
                iconName: "icon-filled-smartphone-portrait",
                translationKey: ee.friendRequestOriginPhoneContactImporter
            },
            [eR.PlayerSearch]: {
                iconName: "icon-filled-magnifying-glass",
                translationKey: ee.friendRequestOriginPlayerSearch
            }
        },
        ek = {
            mutualFriendCount: 0
        };

    function eF(e) {
        if ("string" == typeof e) {
            let t = Date.parse(e);
            return Number.isFinite(t) ? Math.floor(t / 1e3) : void 0
        }
        if ("object" == typeof e && null !== e && "seconds" in e) {
            let t = e.seconds;
            return "number" == typeof t && t > 0 ? t : void 0
        }
    }
    let eB = e => {
            let {
                userId: t
            } = e, {
                translate: a
            } = (0, $.useTranslation)(), {
                AvatarHeadshot: n,
                useUserNames: r
            } = ev(), {
                data: i,
                isSuccess: l,
                isFetching: s
            } = (0, P.useQuery)({
                queryKey: ["multiProfileInsights", t],
                queryFn: () => (0, eD.fetchMultiProfileInsights)(t),
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [o, c] = (0, w.useState)(ek);
            (0, w.useEffect)(() => {
                if (!l) return void c(ek);
                let e = i.userInsights?.find(e => e.targetUser === t || String(e.targetUser) === String(t)),
                    a = e?.profileInsights;
                c(function(e) {
                    let t, a, n, r;
                    if (0 === e.length) return {
                        mutualFriendCount: 0
                    };
                    let i = 0;
                    for (let l of e) {
                        l.userAgeVerifiedBracket && (n = l.userAgeVerifiedBracket);
                        let e = l.mutualFriendInsight?.mutualFriends;
                        e && (i = Object.keys(e).length);
                        let s = l.friendshipAgeInsight,
                            o = eF(s?.friendsSinceDateTime);
                        o && (t = o);
                        let c = l.accountCreationDateInsight,
                            d = eF(c?.accountCreatedDateTime);
                        d && (a = new Date(1e3 * d).getFullYear());
                        let u = l.friendRequestOriginInsight;
                        u?.friendRequestOriginSource && (r = eL[u.friendRequestOriginSource])
                    }
                    return {
                        mutualFriendCount: i,
                        friendshipStartUnixSeconds: t,
                        accountCreationYear: a,
                        userAgeVerifiedBracketCatalogKey: n,
                        friendRequestOriginDisplay: r
                    }
                }(Array.isArray(a) ? a : []))
            }, [i, l, t]);
            let {
                mutualFriendCount: d,
                friendshipStartUnixSeconds: u,
                accountCreationYear: m,
                userAgeVerifiedBracketCatalogKey: g,
                friendRequestOriginDisplay: p
            } = o, f = r(t), h = (0, w.useMemo)(() => (function(e, t, a) {
                if (null == e || e <= 0) return "";
                let n = Math.floor(Math.max(0, ((void 0) ?? Math.floor(Date.now() / 1e3)) - e) / 60 / 60 / 24);
                if (n >= 365) {
                    let e = Math.floor(n / 365);
                    return 1 === e ? t(a.connectedOneYear) : t(a.connectedNumYears, {
                        num: e
                    })
                }
                if (n >= 30) {
                    let e = Math.floor(n / 30);
                    return 1 === e ? t(a.connectedOneMonth) : t(a.connectedNumMonths, {
                        num: e
                    })
                }
                return 1 === n ? t(a.connectedOneDay) : n > 1 ? t(a.connectedNumDays, {
                    num: n
                }) : t(a.newFriend)
            })(u, a, ee), [u, a]), I = g ?? "", v = I ? a(I) : "", A = v ? `${a(ee.ageGroupLabel)} ${v}` : "", E = (0, w.useMemo)(() => [{
                id: "age-group",
                iconName: "icon-filled-shield-check",
                label: A
            }, h ? {
                id: "friendship-duration",
                iconName: "icon-filled-calendar",
                label: h
            } : {
                id: "not-a-friend",
                iconName: "icon-filled-triangle-exclamation",
                label: a(ee.notAFriend)
            }, d > 0 ? {
                id: "mutual-friends",
                iconName: "icon-filled-two-people",
                label: a(ee.mutualFriends, {
                    numConnections: d
                })
            } : {
                id: "no-mutual-friends",
                iconName: "icon-filled-triangle-exclamation",
                label: a(ee.noMutualFriends)
            }, ...p ? [{
                id: "friend-request-origin",
                iconName: p.iconName,
                label: a(p.translationKey)
            }] : [], {
                id: "joined-year",
                iconName: "icon-filled-circle-i",
                label: a(ee.joinedInYear, {
                    year: m ?? ""
                })
            }].filter(e => {
                var t;
                return !!(t = e.label) && ("string" != typeof t || t.length > 0)
            }), [m, A, h, p, d, a]);
            return (0, b.jsxs)("div", {
                className: "radius-large bg-shift-100 padding-large flex flex-col gap-large",
                children: [(0, b.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [(0, b.jsxs)("div", {
                        className: "trusted-friend-social-avatar-circle bg-shift-200",
                        children: [(0, b.jsx)(n, {
                            userId: t,
                            className: "trusted-friend-social-avatar-thumb radius-circle"
                        }), (0, b.jsx)("div", {
                            className: "trusted-friend-social-avatar-loading-overlay",
                            "aria-hidden": !0
                        })]
                    }), (0, b.jsxs)("div", {
                        className: "flex flex-col gap-xxsmall min-width-0",
                        children: [(0, b.jsx)("p", {
                            className: "text-heading-small text-overflow-ellipsis margin-none",
                            children: f?.combinedName ?? ""
                        }), (0, b.jsx)("p", {
                            className: "text-body-medium content-default text-overflow-ellipsis margin-none",
                            children: f?.username ?? ""
                        })]
                    })]
                }), E.length && !s ? (0, b.jsx)("ul", {
                    className: "flex flex-row flex-wrap gap-medium justify-start items-center list-none margin-none padding-none",
                    children: E.map(e => {
                        let {
                            id: t,
                            iconName: a,
                            label: n
                        } = e;
                        return (0, b.jsxs)("li", {
                            className: "inline-flex max-width-full flex-row items-center gap-xsmall",
                            children: [(0, b.jsx)(O.Icon, {
                                name: a,
                                size: "XSmall",
                                className: "content-default shrink-0"
                            }), (0, b.jsx)("span", {
                                className: "text-body-medium content-default min-width-0",
                                children: n
                            })]
                        }, t)
                    })
                }) : null]
            })
        },
        eU = e => {
            let {
                open: t,
                onClose: a,
                userId: n,
                linkTokens: r,
                onComplete: i,
                modalVariant: l,
                trustedFriendAction: s,
                setToastMessage: o
            } = e, {
                translate: c
            } = (0, $.useTranslation)(), {
                buttonConfig: d,
                performPrimaryAction: u
            } = function(e) {
                let {
                    userId: t,
                    linkTokens: a,
                    trustedFriendAction: n,
                    onClose: r,
                    setToastMessage: i,
                    onComplete: l
                } = e, {
                    translate: s
                } = (0, $.useTranslation)(), o = (0, eh.useQueryClient)(), {
                    startAccessManagementUpsell: c,
                    useUserNames: d
                } = ev(), u = d(t), m = (0, w.useMemo)(() => (function(e) {
                    if (!e || !(e in ei)) return;
                    let t = ep[e];
                    return {
                        primary: t.primary,
                        secondary: t.secondary,
                        handler: t.handler
                    }
                })(n), [n]), g = (0, w.useCallback)(async () => {
                    if (!m) return;
                    let {
                        handler: e
                    } = m, n = u?.username ?? "", d = async () => {
                        await o.invalidateQueries({
                            queryKey: ["trustedFriendStatus", t]
                        }), await o.invalidateQueries({
                            queryKey: M(t, a)
                        })
                    }, g = async () => {
                        if (!a?.length) throw Error("useGetTrustedFriendsModalButtons: linkTokens required for link accept flow");
                        await ex(t, a), await eP(t, a)
                    }, p = async () => {
                        await e_(eS(t).then(e => {
                            let {
                                link: t
                            } = e;
                            return t
                        })), i(s(ee.trustedFriendLinkCopied)), await d(), await l?.(), r(!0)
                    }, f = async () => {
                        i(s(ee.trustedFriendRequestSent)), await d(), await l?.(), r(!0)
                    }, h = async () => {
                        i(s(ee.acceptedTrustedFriend, {
                            username: n
                        })), await d(), await l?.(), r(!0)
                    }, I = async e => {
                        switch (e) {
                            case el:
                                await l?.(), r(!0);
                                break;
                            case es:
                                await ew(t), await f();
                                break;
                            case eo:
                                await eC(t), await h();
                                break;
                            case ec:
                                await g(), await h();
                                break;
                            case ed:
                                r(!1), await eN(c, t), await l?.();
                                break;
                            case eu:
                                r(!1), await g(), await eN(c, t), await l?.();
                                break;
                            case eg:
                                await p()
                        }
                    };
                    try {
                        i(null), await I(e)
                    } catch {
                        i(s(ee.genericError))
                    }
                }, [t, a, s, r, u, i, o, l, m, c]);
                return {
                    buttonConfig: m,
                    performPrimaryAction: g
                }
            }({
                userId: n,
                linkTokens: r,
                trustedFriendAction: s,
                onClose: a,
                setToastMessage: o,
                onComplete: i
            }), m = (0, w.useCallback)(e => {
                e || a(!1)
            }, [a]), g = (0, w.useMemo)(() => ef[l], [l]), p = (0, w.useCallback)(() => {
                d?.primary.isDisabled || u().catch(() => void 0)
            }, [d, u]);
            return (0, b.jsx)(V.Dialog, {
                open: t,
                onOpenChange: m,
                size: "Medium",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: "Close",
                children: (0, b.jsxs)(V.DialogContent, {
                    children: [(0, b.jsxs)(V.DialogBody, {
                        className: "flex flex-col gap-medium",
                        children: [(0, b.jsx)(V.DialogTitle, {
                            className: "text-heading-small margin-none",
                            children: c(g.title)
                        }), (0, b.jsxs)("div", {
                            className: "text-body-medium content-default flex flex-col gap-xsmall",
                            children: [c(g.description), (0, b.jsx)("a", {
                                href: "https://help.roblox.com/hc/articles/37725513985812",
                                target: "_blank",
                                rel: "noreferrer",
                                className: "trusted-friends-modal-learn-more-link text-body-medium content-default",
                                children: c(ee.learnMore)
                            })]
                        }), (0, b.jsx)(eB, {
                            userId: n
                        })]
                    }), (0, b.jsx)(V.DialogFooter, {
                        className: "flex flex-col gap-small",
                        children: (0, b.jsxs)("div", {
                            className: "flex width-full min-width-0 flex-row gap-small items-center",
                            children: [(0, b.jsx)(j.Button, {
                                variant: "Emphasis",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                isDisabled: d?.primary.isDisabled === !0,
                                onClick: p,
                                children: (0, b.jsxs)("span", {
                                    className: "flex width-full min-width-0 flex-row items-center justify-center gap-small",
                                    children: [d?.primary.showVpcIcon ? (0, b.jsx)(O.Icon, {
                                        name: "icon-regular-lock-closed",
                                        size: "Medium",
                                        className: "flex shrink-0 items-center justify-center",
                                        "aria-hidden": !0
                                    }) : null, (0, b.jsx)("span", {
                                        className: "min-width-0",
                                        children: c(d?.primary.textKey ?? "")
                                    })]
                                })
                            }), d?.secondary ? (0, b.jsx)(j.Button, {
                                variant: "Standard",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                onClick: () => {
                                    a(!1)
                                },
                                children: c(d.secondary.textKey)
                            }) : null]
                        })
                    })]
                })
            })
        },
        ej = e => {
            let {
                open: t,
                onClose: a,
                userId: n,
                linkTokens: r,
                onComplete: i
            } = e, {
                translate: l
            } = (0, $.useTranslation)(), {
                startAccessManagementUpsell: s
            } = ev(), {
                data: o,
                isFetched: c,
                refetch: d
            } = (0, P.useQuery)({
                queryKey: M(n, r),
                queryFn: () => eT(n, {
                    friendRequestToken: r
                }),
                enabled: t,
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [u, m] = (0, w.useState)(null), g = (0, w.useCallback)(() => {
                m(null)
            }, []), p = (0, w.useMemo)(() => t && c ? o && o in ei ? ei[o] : "invalid" : "pending", [t, c, o]), f = (0, w.useCallback)(async () => {
                try {
                    await s({
                        featureName: "TriggerAgeCheckUpsellIncludingVPC",
                        namespace: "core_content/CoreContent",
                        isAsyncCall: !1,
                        usePrologue: !0,
                        featureSpecificData: {
                            context: "trusted-friends-modal"
                        }
                    }) ? d().catch(() => void 0) : a(!1)
                } catch {
                    a(!1)
                }
            }, [a, d, s]);
            (0, w.useEffect)(() => {
                if ("pending" !== p) {
                    if ("UnlockTrustedFriendByFAE" === o) return void f().catch(() => void 0);
                    "invalid" === p && (m(l(ee.genericError)), a(!1))
                }
            }, [p, o, l, a, f]);
            let h = !(!t || "pending" === p || "invalid" === p);
            return (0, b.jsxs)(w.default.Fragment, {
                children: [u ? (0, b.jsx)(G.Snackbar, {
                    title: u,
                    onClose: g,
                    shouldAutoDismiss: !0
                }) : null, h && (0, b.jsx)(eU, {
                    open: t,
                    onClose: a,
                    userId: n,
                    linkTokens: r,
                    onComplete: i,
                    modalVariant: p,
                    trustedFriendAction: o,
                    setToastMessage: m
                })]
            })
        };
    var eV = e.i(266712),
        eO = e.i(44170),
        eG = e.i(145420),
        e$ = e.i(175067),
        eM = e.i(460987),
        eX = e.i(100266),
        eK = e.i(723941),
        eW = e.i(476752),
        eZ = e.i(851460),
        eQ = ((r = {}).GameDetails = "game_details", r.Profile = "profile", r.Home = "home", r.Games = "games", r.Avatar = "avatar", r.Catalog = "catalog", r.Friends = "friends", r.ItemDetails = "item_details", r.Navigation = "navigation", r.PlaceId = "placeId", r.UserId = "userId", r.ShareLinks = "share_links", r.Chat = "chat", r.GiftCards = "gift_cards", r.NotificationSettings = "notification_settings", r.AccountInfo = "account_info", r.PrivacySettings = "privacy_settings", r.AppPermissionsSettings = "app_permissions_settings", r.ScreentimeSubsettings = "screentime_subsettings", r.BlockedExperiencesSubsettings = "blocked_experiences_subsettings", r.BlockedUsersSubsettings = "blocked_users_subsettings", r.ExperienceChatSubsettings = "experience_chat_subsettings", r.PartySubsettings = "party_subsettings", r.VoiceSubsettings = "voice_subsettings", r.CommunicationSettings = "communication_settings", r.CommunicationSubsettings = "communication_subsettings", r.TradingInventorySubsettings = "trading_inventory_subsettings", r.PrivateServerSubsettings = "private_server_subsettings", r.FriendsContactsSubsettings = "friends_contacts_subsettings", r.VisibilitySubsettings = "visibility_subsettings", r.ParentalControls = "parental_controls", r.SpendingSettings = "spending_settings", r.RobuxSettings = "robux_settings", r.Group = "group", r.ExternalWebUrl = "external_web_link", r.SecurityAlert = "security_alert", r.Fae = "fae", r.Messages = "messages", r.BuyRobux = "buy_robux", r.CurrencyTransfer = "currency_transfer", r.ProfileCard = "profile_card", r.AmpWizard = "amp_wizard", r.SupportCenter = "support_center", r.PlusUpsell = "plus_upsell", r.PlusReferralDashboard = "plus_referral_dashboard", r.PlusOnboarding = "plus_onboarding", r.PlusSubscribe = "plus_subscribe", r.PlusWebview = "plus_webview", r.AcceptGift = "accept_gift", r.Moments = "moments", r.Campaign = "campaign", r);
    (i = {}).Asset = "Asset", i.Bundle = "Bundle", i.Look = "Look";
    let ez = {
            Asset: "/catalog",
            Bundle: "/bundles",
            Look: "/looks"
        },
        eY = {
            home: "/home",
            games: "/games",
            catalog: "/catalog",
            friends: "/users/friends",
            gift_cards: "/giftcards",
            notification_settings: "/my/account#!/notifications",
            account_info: "/my/account#!/info",
            privacy_settings: "/my/account#!/privacy",
            parental_controls: "/my/account#!/parental-controls",
            spending_settings: "/my/account#!/billing",
            robux_settings: "/my/account#!/robux",
            app_permissions_settings: "/my/account#!/app-permissions",
            screentime_subsettings: "/my/account#!/privacy/Screentime",
            blocked_experiences_subsettings: "/my/account#!/privacy/ContentRestrictions/BlockedExperiences",
            blocked_users_subsettings: "/my/account#!/privacy/BlockedUsers",
            experience_chat_subsettings: "/my/account#!/privacy/Communication/ExperienceChat",
            party_subsettings: "/my/account#!/privacy/Communication/Party",
            voice_subsettings: "/my/account#!/privacy/Communication/Voice",
            communication_settings: "/my/account#!/privacy/Communication",
            communication_subsettings: "/my/account#!/privacy/Communication",
            trading_inventory_subsettings: "/my/account#!/privacy/TradingAndInventory",
            friends_contacts_subsettings: "/my/account#!/privacy/FriendsAndContacts",
            private_server_subsettings: "/my/account#!/privacy/VisibilityAndPrivateServers/PrivateServerPrivacy",
            visibility_subsettings: "/my/account#!/privacy/VisibilityAndPrivateServers/Visibility",
            messages: "/my/messages/#!/inbox",
            buy_robux: "/upgrades/robux",
            plus_webview: "/plus"
        },
        eH = {
            Home: "/home",
            Games: "/games",
            Users: "/users",
            Groups: "/groups",
            Profile: "/profile",
            GameStart: "/games/start",
            GiftCards: "/giftcards",
            ExperienceLauncher: "roblox://experiences/start?",
            Asset: "/catalog",
            Bundle: "/bundles",
            Look: "/looks",
            AppLauncher: "roblox://navigation",
            ContentPost: "/content_posts",
            Avatar: "/my/avatar",
            SecurityAlert: "/security-feedback",
            SupportCenter: "/support-center",
            Plus: "/plus",
            Spotlight: "/spotlight"
        },
        eq = (e, t, a) => ({
            type: "linkResolved",
            context: "deepLink",
            params: {
                linkType: a,
                linkStatus: e,
                linkId: t
            }
        }),
        eJ = "DeeplinkParserExperienceDetailsResolutionFailed",
        e0 = (e, t, a) => ({
            eventName: "joinGameFromInviteLink",
            ctx: "shareLinks",
            gamePlayIntentEventCtx: "shareLinks",
            properties: {
                linkStatus: a,
                linkType: "ExperienceInvite",
                placeId: e,
                linkId: t
            }
        });
    var e1 = ((l = e1 || {}).PROFILE_SHARE = "ProfileShare", l.QR_CODE = "QrCode", l),
        e8 = ((s = e8 || {}).AVATAR_ITEM_DETAILS = "AvatarItemDetails", s.AVATAR_ITEM_AFFILIATE = "AvatarItemAffiliate", s.CONTENT_POST = "ContentPost", s.EXPERIENCE_INVITE = "ExperienceInvite", s.EXPERIENCE_AFFILIATE = "ExperienceAffiliate", s.FRIEND_INVITE = "FriendInvite", s.NOTIFICATION_EXPERIENCE_INVITE = "NotificationExperienceInvite", s.PROFILE = "Profile", s.SCREENSHOT_INVITE = "ScreenshotInvite", s.SERVER = "Server", s.EXPERIENCE_DETAILS = "ExperienceDetails", s.EXPERIENCE_EVENT = "ExperienceEvent", s),
        e3 = ((o = e3 || {}).EXPERIENCE_V2 = "ExperienceV2", o.USER_TRUSTED_CONNECTION = "UserTrustedConnection", o.STUDIO_TRUSTED_CONNECTION = "StudioTrustedConnection", o.MOMENTS = "Moments", o.SCHOOL_INVITE = "SchoolInvite", o.REFERRAL = "Referral", o.LANDING_PAGE = "LandingPage", o),
        e2 = ((c = e2 || {}).VALID = "Valid", c.EXPIRED = "Expired", c.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", c),
        e5 = ((d = e5 || {}).VALID = "Valid", d.EXPIRED = "Expired", d.CONSUMED = "Consumed", d.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", d.INVALID = "Invalid", d),
        e9 = ((u = e9 || {}).VALID = "Valid", u.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", u.INVALID = "Invalid", u),
        e4 = ((m = e4 || {}).VALID = "Valid", m.EXPIRED = "Expired", m.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", m),
        e7 = ((g = e7 || {}).INVALID = "Invalid", g.VALID = "Valid", g.EXPIRED = "Expired", g),
        e6 = ((p = e6 || {}).INVALID = "Invalid", p.EXPIRED = "Expired", p.VALID = "Valid", p),
        te = ((f = te || {}).Zendesk = "zendesk", f),
        tt = ((h = tt || {}).INVALID = "Invalid", h.EXPIRED = "Expired", h.VALID = "Valid", h),
        ta = ((I = ta || {}).INVALID = "Invalid", I.VALID = "Valid", I),
        tn = ((v = tn || {}).INVALID = "Invalid", v.EXPIRED = "Expired", v.VALID = "Valid", v),
        tr = ((A = tr || {}).INVALID = "Invalid", A.VALID = "Valid", A),
        ti = ((E = ti || {})[E.INVALID = 0] = "INVALID", E[E.PROFILE = 1] = "PROFILE", E[E.HOME = 2] = "HOME", E);
    let tl = (e, t, a, n, r, i, l) => ({
            rootPlaceId: e,
            placeId: t,
            gameInstanceId: a,
            playerId: n,
            privateServerLinkCode: r,
            referredByPlayerId: i,
            joinData: l
        }),
        ts = (e, t) => {
            let [a, n] = e.split("?"), r = new URLSearchParams(n);
            return t && (t.launchData && "" !== t.launchData && r.append("launchData", t.launchData), t.experienceEventId && "" !== t.experienceEventId && r.append("eventId", t.experienceEventId)), `${a}?${r.toString()}`
        },
        to = async e => {
            let t;
            try {
                await Promise.race([e(), new Promise(e => {
                    t = setTimeout(e, 5e3)
                })])
            } catch {} finally {
                clearTimeout(t)
            }
        }, tc = /\/(\w+)/g, td = /(\w+)=([^&=]+)/g, tu = e => {
            let t = [],
                a = {},
                n = tc.exec(e);
            for (; null != n;) t.push(n[1]), n = tc.exec(e);
            let r = td.exec(e);
            for (; null != r;) {
                let [, t, n] = r;
                a[t] = n, r = td.exec(e)
            }
            return {
                path: t,
                params: a,
                url: e
            }
        };
    var tm = e.i(341332),
        tg = e.i(778579),
        tp = e.i(82927),
        tf = e.i(126392);
    let th = {
            subscribe: (e, t, a) => {
                let n, r = !0;
                return (0, k.getRealtimeClient)().then(i => {
                    if (r) {
                        if (null == i) return void a?.(Error("The realtime client did not load"));
                        i.Subscribe(e, t), n = () => {
                            i.Unsubscribe(e, t)
                        }
                    }
                }), () => {
                    r = !1, n?.()
                }
            },
            subscribeToConnectionEvents: (e, t, a, n) => (0, k.getRealtimeClient)().then(r => {
                if (null == r) return Promise.reject(Error("The realtime client did not load"));
                r.SubscribeToConnectionEvents(e, t, a, n)
            })
        },
        tI = {
            avatarHeadshot: "AvatarHeadShot",
            gameIcon: "GameIcon",
            groupIcon: "GroupIcon",
            assetThumbnail: "Asset",
            bundleThumbnail: "BundleThumbnail",
            gamePassIcon: "GamePass"
        },
        tv = ["names.combinedName", "names.username"],
        tA = {
            startAccessManagementUpsell: e => (0, eV.startAccessManagementUpsell)(e),
            AvatarHeadshot: e => {
                let {
                    userId: t,
                    className: a
                } = e;
                return (0, b.jsx)(R.Thumbnail2d, {
                    type: "AvatarHeadShot",
                    size: "48x48",
                    format: "webp",
                    targetId: t,
                    containerClassName: a,
                    includeProfileFrame: !0
                })
            },
            useUserNames: e => (0, eX.useUserProfiles)([e], tv).data[e]?.names ?? void 0
        },
        tE = (e, t) => T.postUntyped(N.Url.parse(e).getOrThrow(), t, {
            credentials: "include"
        }).getOrThrow().then(e => ({
            data: e
        })),
        ty = (e, t) => T.get(N.Url.parse(`${eA.default.gamesApi}${e}`).getOrThrow(), t, {
            credentials: "include"
        }),
        tb = e => {
            let t = (0, e$.getGameLauncher)();
            return null != t && (t.joinMultiplayerGame((0, eM.withJoinAttemptId)({
                placeId: e,
                isPlayTogetherGame: !1
            })), !0)
        },
        {
            navigateToDeepLink: tC
        } = (y = {
            getDeviceMeta: () => (0, tm.getDeviceMeta)(),
            get navigateToHybridFeature() {
                let e = window.Roblox?.Hybrid?.Navigation;
                return e ? t => {
                    e.navigateToFeature(t, () => !0)
                } : void 0
            },
            sendEvent: (e, t, a) => {
                (0, tg.sendEventWithTarget)(e, t, a)
            },
            fireCounter: e => {
                (0, eG.fireEvent)(e)
            },
            resolveShareLinks: (e, t) => tE(`${eA.default.shareLinksApi}/v1/resolve-link`, {
                linkId: e,
                linkType: t
            }),
            resolveShareLinksV2: e => tE(`${eA.default.shareLinksApiV2}/v2/resolve`, {
                linkId: e
            }),
            getPlaceIdFromUniverseId: e => ty(`/v1/games?universeIds[]=${e}`, S.object({
                data: S.array(S.object({
                    rootPlaceId: S.optional(S.number())
                }))
            })).andThen(t => {
                let {
                    data: a
                } = t, n = a[0]?.rootPlaceId;
                return n ? (0, F.ok)(n) : (0, F.err)(Error(`Root place ID not found for universe ID: ${e}`))
            }).getOrThrow(),
            getUniverseIdFromPlaceId: e => ty(`/v1/games/multiget-place-details?placeIds=${String((0,B.parseInt)(e))}`, S.array(S.object({
                universeId: S.optional(S.number())
            }))).andThen(t => {
                let a = t[0]?.universeId;
                return a ? (0, F.ok)(a) : (0, F.err)(Error(`Universe ID not found for place ID: ${e}`))
            }).getOrThrow(),
            launchGame: function() {
                let e;
                for (var t = arguments.length, a = Array(t), n = 0; n < t; n++) a[n] = arguments[n];
                let [r, i] = a, l = (0, e$.getGameLauncher)();
                if (null == l) return;
                let s = (0, U.generateRandomUuid)(),
                    o = i.gamePlayIntentEventCtx,
                    c = {
                        ...i.properties,
                        joinAttemptId: s
                    },
                    {
                        rootPlaceId: d,
                        placeId: u,
                        gameInstanceId: m,
                        playerId: g,
                        joinData: p,
                        privateServerLinkCode: f,
                        referredByPlayerId: h
                    } = r;
                if (null == u) return;
                let I = (e, t) => {
                    (0, tg.sendEventWithTarget)(i.eventName, i.ctx, {
                        ...c,
                        ...e
                    }), (0, tg.sendGamePlayEvent)(o, t, void 0, s)
                };
                return u === d && m ? (I({
                    gameInstanceId: m
                }, d), e = l.joinGameInstance((0, eM.withJoinAttemptId)({
                    placeId: u,
                    gameId: m,
                    isPlayTogetherGame: !0,
                    referredByPlayerId: h
                }, s, o))) : d && g ? (I({
                    playerId: g
                }, d), e = l.followPlayerIntoGame((0, eM.withJoinAttemptId)({
                    userId: g
                }, s, o))) : f ? (I({}, u), e = l.joinPrivateGame((0, eM.withJoinAttemptId)({
                    placeId: u,
                    accessCode: null,
                    linkCode: f
                }, s, o))) : (I({}, u), e = l.joinMultiplayerGame((0, eM.withJoinAttemptId)({
                    placeId: u,
                    launchData: p?.launchData,
                    eventId: p?.eventId,
                    isPlayTogetherGame: !1,
                    referredByPlayerId: h
                }, s, o))), e
            },
            joinMultiplayerGame: tb,
            startGameWithDeepLinkUrl: (e, t) => {
                let a = (0, e$.getGameLauncher)();
                return null != a && (a.startGameWithDeepLinkUrl(e, t), !0)
            },
            startDeepLinkFlow: e => {
                let t = (0, e$.getGameLauncher)();
                return null != t && (t.startDeepLinkFlow(e), !0)
            },
            openStudio: e => {
                let {
                    placeId: t,
                    universeId: a,
                    startTeamTest: n,
                    instanceId: r,
                    annotationId: i
                } = e, l = (0, e$.getGameLauncher)();
                return !!t && !!a && null != l && (l.editGameInStudio({
                    placeId: t,
                    universeId: a,
                    startTeamTest: n,
                    instanceId: r,
                    annotationId: i
                }), !0)
            },
            startAccessManagementUpsell: e => (0, eV.startAccessManagementUpsell)(e),
            startChat: e => {
                (0, tm.getDeviceMeta)().isInApp ? window.location.href = `roblox://navigation/chat?userId=${e}&entryPoint=AppShellWebView` : document.dispatchEvent(new CustomEvent("Roblox.Chat.StartChat", {
                    detail: {
                        userId: (0, B.parseInt)(e)
                    }
                })), (0, tg.sendEventWithTarget)("startChatByUser", "click", {
                    userId: e
                })
            },
            getQueryParam: e => (0, tp.getQueryParam)(e),
            getHelpDeskUrl: (e, t) => ((e, t, a) => {
                let n = a ?? "https://en.help.roblox.com/hc/";
                return null != e && e && /^[a-zA-Z0-9-_]+$/.test(e) ? n += (e => {
                    let t = {
                        "zh-cn": "zh-cn",
                        zh_cn: "zh-cn",
                        "zh-cjv": "zh-cn",
                        zh_cjv: "zh-cn",
                        "zh-hans": "zh-cn",
                        zh_hans: "zh-cn",
                        "zh-tw": "zh-tw",
                        zh_tw: "zh-tw",
                        "zh-hant": "zh-tw",
                        zh_hant: "zh-tw",
                        "en-us": "en-us",
                        en_us: "en-us",
                        en: "en-us",
                        "en-gb": "en-gb",
                        en_gb: "en-gb",
                        "fr-ca": "fr-ca",
                        fr_ca: "fr-ca",
                        nb: "no",
                        "nb-no": "no",
                        nb_no: "no"
                    };
                    if (t[e]) return t[e];
                    let a = e.split(/[^a-zA-Z0-9]/).filter(Boolean);
                    return a[0] ? a[0] : "en"
                })(e) : n += "en-us", t && /^[a-zA-Z0-9]+$/.test(t) && (n += `/articles/${t}`), n
            })(e, t)
        }, a = {
            [eQ.Navigation]: e => ((e, t) => {
                let a, {
                        path: n,
                        params: r
                    } = t,
                    i = n[1];
                if (eY[i])
                    for (let [e, t] of(a = eY[i], Object.entries(r))) a = a.replace(`{${e}}`, t);
                else if (i === eQ.ItemDetails.valueOf() && r.itemType && r.itemId) a = `${ez[r.itemType]}/${r.itemId}`;
                else if (i === eQ.GameDetails && r.gameId) return e.getPlaceIdFromUniverseId(r.gameId).then(e => !!e && (window.location.href = `${eH.Games}/${e}`, !0)).catch(() => !1);
                else if (i === eQ.Profile || i === eQ.ProfileCard) r.userId ? a = `${eH.Users}/${r.userId}${eH.Profile}` : r.groupId && (a = `${eH.Groups}/${r.groupId}`);
                else if (i === eQ.GiftCards) a = eH.GiftCards;
                else if (i === eQ.ShareLinks) {
                    if ("v2" === r.v && void 0 !== r.code) {
                        let a = r.code || "";
                        return e.resolveShareLinksV2(r.code).then(async n => {
                            if ("Referral" === n.data.linkType) {
                                let t = n.data.status,
                                    r = eq(t, a, e3.REFERRAL);
                                e.sendEvent(r.type, r.context, r.params), "Valid" !== t && e.fireCounter("DeeplinkParserRobloxPlusReferralResolutionFailed");
                                let i = n.data.targetId ? `&referrerId=${n.data.targetId}` : "",
                                    l = "Valid" === t ? `referralCode=${a}${i}` : `referralStatus=${t}`;
                                return window.location.href = `${eH.Plus}?ctx=plus_referral&${l}`, !0
                            }
                            if ("LandingPage" === n.data.linkType) {
                                let t = eq(n.data.status, a, e3.LANDING_PAGE);
                                e.sendEvent(t.type, t.context, t.params);
                                let r = "string" == typeof n.data.targetId ? n.data.targetId.toLowerCase() : "",
                                    i = "" !== r && "." !== r && ".." !== r && !/[/\\]/.test(r);
                                if ("Valid" === n.data.status && i || e.fireCounter("DeeplinkParserLandingPageResolutionFailed"), !i) return !1;
                                let l = "Valid" === n.data.status ? `?referrerCode=${a}` : "";
                                return window.location.href = `${eH.Spotlight}/${encodeURIComponent(r)}${l}`, !0
                            }
                            if ("Invalid" === n.data.status) return !1;
                            let i = eq(n.data.status, a, e3.EXPERIENCE_V2);
                            if (e.sendEvent(i.type, i.context, i.params), "Experience" === n.data.linkType && n.data.targetId) {
                                let t = n.data.customData || "{}";
                                await to(() => e.launchGame(tl(n.data.targetId, n.data.targetId, void 0, void 0, void 0, void 0, {
                                    launchData: t
                                }), e0(n.data.targetId, a, n.data.status))), window.location.href = `${eH.Games}/${n.data.targetId}`
                            } else if (("StudioEdit" === n.data.linkType || "StudioTeamTest" === n.data.linkType) && n.data.targetId) return e.getUniverseIdFromPlaceId(n.data.targetId).then(t => {
                                let a = t.toString();
                                if (!a) return !1;
                                let i = "StudioTeamTest" === n.data.linkType,
                                    l = {};
                                return "StudioEdit" === n.data.linkType && (r.instanceId && (l.instanceId = r.instanceId), r.annotationId && (l.annotationId = r.annotationId)), !1 !== e.openStudio({
                                    placeId: n.data.targetId,
                                    universeId: a,
                                    startTeamTest: i,
                                    instanceId: l.instanceId,
                                    annotationId: l.annotationId
                                })
                            }).catch(() => !1);
                            else if (("UserTrustedConnection" === n.data.linkType || "StudioTrustedConnection" === n.data.linkType) && n.data.targetId) {
                                if (!(0, B.parseInt)(n.data.targetId)) return !1;
                                let r = "UserTrustedConnection" === n.data.linkType ? e3.USER_TRUSTED_CONNECTION : e3.STUDIO_TRUSTED_CONNECTION,
                                    i = eq(n.data.status, a, r);
                                e.sendEvent(i.type, i.context, i.params), r === e3.USER_TRUSTED_CONNECTION && (window.location.href = t.url), window.location.href = `${eH.Users}/${n.data.targetId}${eH.Profile}?trustedFriendLinkCode=${a}`
                            } else if ("Moments" === n.data.linkType && n.data.targetId) {
                                let r = eq(n.data.status, a, e3.MOMENTS);
                                e.sendEvent(r.type, r.context, r.params), window.location.href = t.url
                            } else if ("SchoolInvite" === n.data.linkType) {
                                let r = eq(n.data.status, a, e3.SCHOOL_INVITE);
                                if (e.sendEvent(r.type, r.context, r.params), "Valid" !== n.data.status) return e.fireCounter("DeeplinkParserSchoolInviteResolutionFailed"), !1;
                                e.startDeepLinkFlow(t.url) || (window.location.href = t.url)
                            }
                            return !0
                        }).catch(() => !1)
                    }
                    switch (r.type) {
                        case e8.EXPERIENCE_INVITE:
                            if (null != r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e8.EXPERIENCE_INVITE).then(async a => {
                                    let n = a?.data?.experienceInviteData;
                                    if (n?.placeId == null) return !1;
                                    let i = eq(n.status, t, e8.EXPERIENCE_INVITE);
                                    return (e.sendEvent(i.type, i.context, i.params), n.status === e2.VALID && n.instanceId) ? (await to(() => e.launchGame(tl(n.placeId, n.placeId, n.instanceId, void 0, void 0, n.inviterId), e0(n.placeId.toString(), t, n.status))), window.location.href = `${eH.Games}/${n.placeId}`, !0) : (n.status === e2.EXPIRED || n.status === e2.INVITER_NOT_IN_EXPERIENCE) && (window.localStorage.setItem("ref_info", (0, eW.stringToBase64)(eK.serialize({
                                        [n.placeId.toString()]: n.inviterId.toString()
                                    }).value)), window.location.href = `${eH.Games}/${n.placeId}?experienceInviteLinkId=${r.code}&experienceInviteStatus=${n.status}`, !0)
                                }).catch(() => (e.fireCounter("DeeplinkParserInviteResolutionFailed"), !1))
                            }
                            break;
                        case e8.NOTIFICATION_EXPERIENCE_INVITE:
                            if (r.code) return e.resolveShareLinks(r.code, e8.NOTIFICATION_EXPERIENCE_INVITE).then(t => {
                                let a = t?.data?.notificationExperienceInviteData;
                                if (a?.placeId) {
                                    let t = a.instanceId && a.status === e2.VALID,
                                        n = `${eH.ExperienceLauncher}placeId=${a.placeId}${a.launchData?`&launchData=${encodeURIComponent(encodeURIComponent(a.launchData))}`:""}${t?`&gameInstanceId=${a.instanceId}`:""}${a.inviterId?`&referredByPlayerId=${a.inviterId}`:""}`;
                                    return !1 !== e.startGameWithDeepLinkUrl(n, a.placeId)
                                }
                                return !1
                            }).catch(() => (e.fireCounter("DeeplinkParserNotificationInviteResolutionFailed"), !1));
                            break;
                        case e8.FRIEND_INVITE:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e8.FRIEND_INVITE).then(a => {
                                    let n = a?.data?.friendInviteData;
                                    if (n?.senderUserId == null) return !1;
                                    let r = eq(n.status, t, e8.FRIEND_INVITE);
                                    return e.sendEvent(r.type, r.context, r.params), (n.status === e5.VALID || n.status === e5.CONSUMED || n.status === e5.EXPIRED) && (window.location.href = `${eH.Users}/${n.senderUserId}${eH.Profile}`, !0)
                                }).catch(() => (e.fireCounter("DeeplinkParserFriendRequestResolutionFailed"), !1))
                            }
                            break;
                        case e8.PROFILE:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e8.PROFILE).then(a => {
                                    let n = a?.data?.profileLinkResolutionResponseData;
                                    if (n?.userId == null) return !1;
                                    let r = eq(n.status, t, e8.PROFILE);
                                    if (e.sendEvent(r.type, r.context, r.params), n.status === e9.VALID) {
                                        let t = (e => {
                                            switch (e?.toLowerCase()) {
                                                case e1.PROFILE_SHARE.toLowerCase():
                                                    return e1.PROFILE_SHARE;
                                                case e1.QR_CODE.toLowerCase():
                                                default:
                                                    return e1.QR_CODE
                                            }
                                        })(e.getQueryParam("source"));
                                        return window.location.href = `${eH.Users}/${n.userId}${eH.Profile}?friendshipSourceType=${t}`, !0
                                    }
                                    return !1
                                }).catch(() => (e.fireCounter("DeeplinkParserProfileShareResolutionFailed"), !1))
                            }
                            break;
                        case e8.SCREENSHOT_INVITE:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e8.SCREENSHOT_INVITE).then(a => {
                                    let n = a?.data?.screenshotInviteData;
                                    if (n?.placeId == null || ![e4.EXPIRED, e4.INVITER_NOT_IN_EXPERIENCE, e4.VALID].includes(n.status)) return !1;
                                    let i = eq(n.status, t, e8.SCREENSHOT_INVITE);
                                    if (e.sendEvent(i.type, i.context, i.params), n.status === e4.EXPIRED || n.status === e4.INVITER_NOT_IN_EXPERIENCE) return window.location.href = `${eH.Games}/${n.placeId}?experienceInviteLinkId=${r.code}&experienceInviteStatus=${n.status}`, !0;
                                    let l = `${eH.ExperienceLauncher}placeId=${n.placeId}`;
                                    return n.launchData && (l += `&launchData=${encodeURIComponent(encodeURIComponent(n.launchData))}`), n.instanceId && (l += `&gameInstanceId=${n.instanceId}`), !1 !== e.startGameWithDeepLinkUrl(l, n.placeId)
                                }).catch(() => (e.fireCounter("DeeplinkParserScreenshotInviteShareResolutionFailed"), !1))
                            }
                            break;
                        case e8.SERVER:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e8.SERVER).then(a => {
                                    let n = a?.data?.privateServerInviteData;
                                    return n?.universeId != null && !![e7.VALID, e7.EXPIRED].includes(n.status) && (e.getPlaceIdFromUniverseId(n.universeId.toString()).then(a => {
                                        if (!a) return !1;
                                        let r = eq(n.status, t, e8.SERVER);
                                        return e.sendEvent(r.type, r.context, r.params), window.location.href = `${eH.Games}/${a}?privateServerLinkCode=${n.linkCode}`, !0
                                    }).catch(() => !1), !0)
                                }).catch(() => (e.fireCounter("DeeplinkParserPrivateServerLinkResolutionFailed"), !1))
                            }
                            break;
                        case e8.EXPERIENCE_AFFILIATE: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e8.EXPERIENCE_AFFILIATE).then(a => {
                                let n = a?.data?.experienceAffiliateData;
                                if (n?.status !== ta.VALID) return !1;
                                if (n?.universeId == null) {
                                    let a = eq(n.status, t, e8.EXPERIENCE_AFFILIATE);
                                    if (e.sendEvent(a.type, a.context, a.params), n.fallbackType === ti.PROFILE && n.fallbackId) window.location.href = `${eH.Users}/${n.fallbackId}${eH.Profile}`;
                                    else {
                                        let e = `${window.location.protocol}/${window.location.hostname}${window.location.pathname}?type=${e8.EXPERIENCE_AFFILIATE}&code=${r.code}`;
                                        window.location.href = `/?referralUrl=${encodeURIComponent(e)}`
                                    }
                                    return !0
                                }
                                return e.getPlaceIdFromUniverseId(n.universeId.toString()).then(a => {
                                    if (!a) return !1;
                                    let i = eq(n.status, t, e8.EXPERIENCE_AFFILIATE);
                                    e.sendEvent(i.type, i.context, i.params);
                                    let l = `${window.location.protocol}//${window.location.hostname}${window.location.pathname}?type=${e8.EXPERIENCE_AFFILIATE}&code=${r.code}`,
                                        s = `${eH.Games}/${a}?shareLinkSourceType=${e8.EXPERIENCE_AFFILIATE}&referralUrl=${encodeURIComponent(l)}`;
                                    return s = ts(s, n.joinData), window.location.href = s, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(eJ), !1))
                        }
                        case e8.EXPERIENCE_DETAILS: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e8.EXPERIENCE_DETAILS).then(a => {
                                let n = a?.data?.experienceDetailsInviteData;
                                return n?.universeId != null && n.status === e6.VALID && e.getPlaceIdFromUniverseId(n.universeId.toString()).then(a => {
                                    if (!a) return !1;
                                    let r = eq(n.status, t, e8.EXPERIENCE_DETAILS);
                                    return e.sendEvent(r.type, r.context, r.params), window.location.href = `${eH.Games}/${a}?shareLinkSourceType=${e8.EXPERIENCE_DETAILS}`, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(eJ), !1))
                        }
                        case e8.AVATAR_ITEM_DETAILS:
                        case e8.AVATAR_ITEM_AFFILIATE: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r, a = r.type === e8.AVATAR_ITEM_AFFILIATE ? e8.AVATAR_ITEM_AFFILIATE : e8.AVATAR_ITEM_DETAILS;
                            return e.resolveShareLinks(r.code, a).then(n => {
                                let i = n?.data?.avatarItemDetailsData;
                                if (i?.itemId == null || "" === i.itemId || "0" === i.itemId || !(i.itemType in eH) || i.status !== tt.VALID) return !1;
                                let l = i.itemType,
                                    s = eq(i.status, t, a);
                                return e.sendEvent(s.type, s.context, s.params), window.location.href = `${eH[l]}/${i.itemId}?pid=share&is_retargeting=false&deep_link_value=${r.code}`, !0
                            }).catch(() => (e.fireCounter(a === e8.AVATAR_ITEM_AFFILIATE ? "DeeplinkParserAvatarItemAffiliateResolutionFailed" : "DeeplinkParserAvatarItemDetailsResolutionFailed"), !1))
                        }
                        case e8.CONTENT_POST: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e8.CONTENT_POST).then(a => {
                                let n = a?.data?.contentPostData;
                                if (!n || n.status !== tn.VALID) return !1;
                                let r = eq(n.status, t, e8.CONTENT_POST);
                                return e.sendEvent(r.type, r.context, r.params), window.location.href = `${eH.AppLauncher}${eH.ContentPost}?userId=${n.postCreatorId}&postId=${n.postId}`, window.location.href = `${eH.Users}/${n.postCreatorId}${eH.Profile}`, !0
                            }).catch(() => (e.fireCounter("DeeplinkParserContentPostResolutionFailed"), !1))
                        }
                        case e8.EXPERIENCE_EVENT: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e8.EXPERIENCE_EVENT).then(a => {
                                let n = a?.data?.experienceEventData;
                                if (n?.universeId == null || !n.placeId || n.status !== tr.VALID) return !1;
                                let r = eq(n.status, t, e8.EXPERIENCE_EVENT);
                                e.sendEvent(r.type, r.context, r.params);
                                let i = `${eH.ExperienceLauncher}placeId=${n.placeId}`;
                                return i = ts(i, n.joinData), !1 !== e.startGameWithDeepLinkUrl(i, n.placeId)
                            }).catch(() => (e.fireCounter("DeeplinkParserExperienceEventResolutionFailed"), !1))
                        }
                    }
                } else if (i === eQ.Chat && r.userId) return e.startChat(r.userId), Promise.resolve(!0);
                else if (i === eQ.ExternalWebUrl) {
                    let t;
                    if (r.domain === te.Zendesk) {
                        let {
                            articleId: a,
                            locale: n
                        } = r;
                        (t = e.getHelpDeskUrl(n, a)) && window.open(t, "_blank")
                    }
                    return Promise.resolve(!!t)
                } else if (i === eQ.Avatar) a = Object.keys(r).length ? t.url : eH.Avatar;
                else if (i === eQ.Group) r.groupId && (a = r.forumCategoryId && r.forumPostId && r.forumCommentId ? `${eH.Groups}/${r.groupId}#!/forums/category-${r.forumCategoryId}/post/post-${r.forumPostId}/comment/${r.forumCommentId}` : `${eH.Groups}/${r.groupId}`);
                else if (i === eQ.SupportCenter) a = r.universeId && r.ticketId ? `${eH.SupportCenter}#!/tickets/${r.universeId}/${r.ticketId}` : eH.SupportCenter;
                else if (i === eQ.SecurityAlert) a = r.payload && r.username ? `${eH.SecurityAlert}?payload=${r.payload}&username=${r.username}` : `${eH.SecurityAlert}?payload=null&username=`;
                else if (i === eQ.Fae) {
                    let t = e.startAccessManagementUpsell({
                        featureName: "TriggerAgeVerifyRecourse",
                        namespace: "social/Upsells"
                    });
                    return t ? t.then(() => !0).catch(() => !1) : Promise.resolve(!1)
                } else if (i === eQ.CurrencyTransfer) {
                    let n = r.transferrequestid ?? r.transferRequestId ?? r.transferrequestId,
                        i = (r.direction ?? r.Direction)?.toLowerCase(),
                        l = r.userid ?? r.userId,
                        s = r.transferorigination ?? r.transferOrigination;
                    if (n || "send" === i && l && s) {
                        let n = e.getDeviceMeta();
                        if (n?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        a = t.url
                    }
                } else if (i === eQ.AcceptGift) {
                    if (r.giftId) {
                        let n = e.getDeviceMeta();
                        if (n?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        a = t.url
                    }
                } else if (i === eQ.Moments || i === eQ.Campaign) {
                    let n = e.getDeviceMeta();
                    if (n?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                    a = t.url
                } else if (i === eQ.AmpWizard) a = t.url;
                else if (i === eQ.PlusUpsell) a = t.url;
                else if (i === eQ.PlusReferralDashboard) a = t.url;
                else if (i === eQ.PlusOnboarding) a = t.url;
                else if (i === eQ.PlusSubscribe) {
                    let e = eZ.UrlSearchParams.new([..."PlusReferralLandingSheet" === r.surface ? [
                        ["ctx", "plus_referral"]
                    ] : [], ...r.referrer_id ? [
                        ["referrerId", r.referrer_id]
                    ] : []]).toString();
                    a = e ? `${eH.Plus}?${e}` : eH.Plus
                }
                return a ? window.location.href = a : e.fireCounter("DeeplinkParserNavigationFailed"), Promise.resolve(!!a)
            })(y, e),
            [eQ.PlaceId]: e => ((e, t) => {
                let {
                    params: a
                } = t;
                if (!a.placeId) return Promise.resolve(!1);
                if (a.linkCode) return window.location.href = `${eH.Games}/${a.placeId}?privateServerLinkCode=${a.linkCode}`, Promise.resolve(!0);
                if (a.accessCode) return window.location.href = `${eH.GameStart}?placeId=${a.placeId}&accessCode=${a.accessCode}`, Promise.resolve(!0);
                if (a.launchData) {
                    let t = `${eH.ExperienceLauncher}placeId=${a.placeId}${a.launchData?`&launchData=${a.launchData}`:""}`,
                        n = Number(a.placeId);
                    return Promise.resolve(!1 !== e.startGameWithDeepLinkUrl(t, n))
                }
                return Promise.resolve(!1 !== e.joinMultiplayerGame((0, B.parseFloat)(a.placeId) ?? NaN))
            })(y, e),
            [eQ.UserId]: e => {
                let {
                    userId: t
                } = e.params;
                return t && (window.location.href = `/games/start?userId=${t}`), Promise.resolve(!!t)
            },
            [eQ.Group]: e => {
                let {
                    groupId: t
                } = e.params;
                return t && (window.location.href = `/groups/${t}`), Promise.resolve(!!t)
            }
        }, {
            navigateToDeepLink: e => {
                if (y.getDeviceMeta()?.isIosApp && y.navigateToHybridFeature) return y.navigateToHybridFeature({
                    feature: "DeepLink",
                    deepLinkUrlPath: e
                }), Promise.resolve(!0);
                if (y.getDeviceMeta()?.isInApp) return window.location.href = e, Promise.resolve(!0);
                let t = tu(e),
                    n = a[t.path[0]];
                return n ? n(t) : Promise.resolve(!1)
            }
        }),
        tw = e => T.getUntyped((0, D.getPageBaseUrls)().apiGateway.withPath(`/guac-v2/v1/bundles/${e}`), {
            credentials: "include"
        }).getOrThrow(),
        tx = {
            Thumbnail: e => {
                let {
                    type: t,
                    targetId: a,
                    containerClass: n,
                    includeProfileFrame: r
                } = e;
                return (0, b.jsx)(R.Thumbnail2d, {
                    type: tI[t],
                    size: "150x150",
                    format: "webp",
                    targetId: a,
                    containerClassName: n,
                    includeProfileFrame: r
                })
            },
            getLocale: () => (0, L.getLocale)(),
            formatFullDate: e => {
                let t = (0, L.getLocale)(),
                    a = new Intl.DateTimeFormat(t, {
                        year: "numeric",
                        month: "short",
                        day: "numeric"
                    }),
                    n = new Intl.DateTimeFormat(t, {
                        hour: "numeric",
                        minute: "numeric"
                    });
                return `${a.format(e)} | ${n.format(e)}`
            },
            get joinMultiplayerGame() {
                return null == (0, e$.getGameLauncher)() ? null : tb
            },
            parseDeepLink: e => tu(e),
            navigateToDeepLink: e => tC(e),
            getReportAbuseConfig: () => tw("report-abuse-ui"),
            callGuacBehaviour: tw,
            getDeviceMeta: () => (0, tm.getDeviceMeta)(),
            getCurrentUserId: () => String((0, tf.getCurrentUser)()?.id ?? null ?? ""),
            hashStringWithSha256: e => (0, eO.hashStringWithSha256)(e),
            TrustedFriendsModal: e => {
                let {
                    userId: t,
                    linkTokens: a,
                    onClose: n
                } = e;
                return (0, b.jsx)(eI.Provider, {
                    value: tA,
                    children: (0, b.jsx)(ej, {
                        open: !0,
                        userId: t,
                        linkTokens: a,
                        onClose: n
                    })
                })
            },
            TranslationBoundary: e => {
                let {
                    children: t
                } = e;
                return t
            },
            LegacyNotificationTemplate: null
        };
    var tP = e.i(981498),
        tS = e.i(423517),
        tT = e.i(257771),
        t_ = e.i(270784),
        tN = e.i(889375);
    let tR = "Website.Navigation",
        tD = S.looseObject({
            layers: S.record(S.string(), S.looseObject({
                experimentName: S.optional(S.string())
            }))
        }),
        tL = !1,
        tk = async () => {
            if (!tL) {
                tL = !0;
                try {
                    let e = await T.post((0, D.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                        layers: {
                            [tR]: {}
                        }
                    }, tD, {
                        credentials: "include"
                    }).getOrThrow();
                    if (!e.layers[tR]?.experimentName) return;
                    let t = (0, tf.getCurrentUser)()?.id;
                    (0, tN.sendEvent)(tS.EXPOSED_EVENT_NAME, tS.EXPERIMENTATION_TARGET_NAME, (0, tT.buildLayerExposureEvent)(e, tR, null == t ? 0 : (0, tf.userIdToNumber)(t), (0, t_.getBrowserTrackerId)() || "0"))
                } catch {
                    tL = !1
                }
            }
        }, tF = "Website.DownloadFunnel", tB = S.looseObject({
            layers: S.record(S.string(), S.looseObject({
                experimentName: S.optional(S.string())
            }))
        }), tU = !1, tj = async () => {
            if (tU) return;
            tU = !0;
            let e = await T.post((0, D.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [tF]: {}
                }
            }, tB, {
                credentials: "include"
            });
            if (e.isErr()) {
                tU = !1;
                return
            }
            if (!e.value.layers[tF]?.experimentName) return;
            let t = (0, tf.getCurrentUser)()?.id;
            (0, tN.sendEvent)(tS.EXPOSED_EVENT_NAME, tS.EXPERIMENTATION_TARGET_NAME, (0, tT.buildLayerExposureEvent)(e.value, tF, null == t ? 0 : (0, tf.userIdToNumber)(t), (0, t_.getBrowserTrackerId)() || "0"))
        }, tV = "Website.TopSearchResultsPage.Exposure", tO = S.looseObject({
            layers: S.record(S.string(), S.looseObject({
                parameters: S.nullish(S.record(S.string(), S.unknown()))
            }))
        }), tG = !1, t$ = async () => {
            if (tG) return;
            tG = !0;
            let e = await T.post((0, D.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [tV]: {}
                }
            }, tO, {
                credentials: "include"
            });
            if (e.isErr()) {
                tG = !1;
                return
            }
            let t = e.value.layers[tV]?.parameters;
            if (null == t || !("shouldShowTopResults" in t)) return;
            let a = (0, tf.getCurrentUser)()?.id;
            (0, tN.sendEvent)(tS.EXPOSED_EVENT_NAME, tS.EXPERIMENTATION_TARGET_NAME, (0, tT.buildLayerExposureEvent)(e.value, tV, null == a ? 0 : (0, tf.userIdToNumber)(a), (0, t_.getBrowserTrackerId)() || "0"))
        }, tM = S.object({
            plusIdentityBadgeEnabled: S.optional(S.boolean())
        }), tX = {
            queryKey: ["guac/web-plus-identity-badge"],
            queryFn: () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/web-plus-identity-badge"), tM, {
                credentials: "include"
            }).getOrThrow(),
            select: e => {
                let {
                    plusIdentityBadgeEnabled: t
                } = e;
                return !0 === t
            },
            staleTime: 1 / 0
        };
    var tK = e.i(115718);
    let tW = (0, C.default)(() => e.A(957562).then(e => ((0, tP.trackAppShellCounter)("NavLoad", {
            outcome: "loaded"
        }), e), e => {
            throw (0, tP.trackAppShellCounter)("NavLoad", {
                outcome: "failed"
            }), e
        }), {
            loadableGenerated: {
                modules: [379068]
            },
            loading: () => (0, b.jsx)("div", {
                className: "nav-header-offset",
                "aria-hidden": "true"
            })
        }),
        tZ = S.object({
            isVNGComplianceEnabled: S.optional(S.boolean())
        }),
        tQ = () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/intl-auth-compliance"), tZ, {
            credentials: "include"
        }).getOrThrow(),
        tz = S.object({
            notificationsCanAccessStream: S.optional(S.boolean())
        }),
        tY = () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/navigation-header-ui"), tz, {
            credentials: "include"
        }).map(e => {
            let {
                notificationsCanAccessStream: t
            } = e;
            return {
                shouldShowVng: !1,
                notificationsCanAccessStream: t ?? !1
            }
        }).getOrThrow(),
        tH = S.object({
            count: S.number()
        }),
        tq = (e, t) => T.get(N.Url.parse(`https://${e}.${(0,D.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(t), tH, {
            credentials: "include"
        }).map(e => {
            let {
                count: t
            } = e;
            return t
        }).getOrThrow(),
        tJ = () => tq("friends", "/v1/user/friend-requests/count"),
        t0 = () => tq("privatemessages", "/v1/messages/unread/count"),
        t1 = () => tq("trades", "/v1/trades/inbound/count"),
        t8 = e => T.get(N.Url.parse(`https://economy.${(0,D.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}/currency`), S.object({
            robux: S.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        t3 = ["control", "hideCreditAndRobux", "showCreditAndRobux"],
        t2 = S.object({
            creditDisplayConfig: S.nullable(S.string()),
            creditBalance: S.nullable(S.number()),
            currencyCode: S.nullable(S.string())
        }),
        t5 = () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/credit-balance/v1/get-credit-balance-for-navigation"), t2, {
            credentials: "include"
        }).map(e => {
            let {
                creditDisplayConfig: t,
                ...a
            } = e;
            return {
                ...a,
                creditDisplayConfig: t3.find(e => e === t) ?? null
            }
        }).getOrThrow(),
        t9 = () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/robuxbadge/v1/robuxbadge"), S.object({
            is_virtual_item_available: S.boolean(),
            active_virtual_item_start_time_seconds_utc: S.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        t4 = () => T.postUntyped((0, D.getPageBaseUrls)().authApi.withPath("/v2/logout"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(),
        t7 = "Accounts.AccountSwitcher",
        t6 = "Website.LogoutUpsell",
        ae = S.object({
            layers: S.object({
                [t7]: S.object({
                    parameters: S.object({
                        isAccountSwitcherEnabled: S.optional(S.unknown())
                    })
                })
            })
        }),
        at = S.object({
            layers: S.object({
                [t6]: S.object({
                    parameters: S.object({
                        IsPromptsServiceEnabled: S.optional(S.unknown())
                    })
                })
            })
        }),
        aa = () => t ??= T.post((0, D.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [t7]: {}
            }
        }, ae, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[t7].parameters.isAccountSwitcherEnabled
        }).getOrDefault(!1),
        an = () => T.post((0, D.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [t6]: {}
            }
        }, at, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[t6].parameters.IsPromptsServiceEnabled
        }).getOrDefault(!1),
        ar = S.object({
            IsEmailUpsellAtLogoutEnabled: S.optional(S.boolean())
        }),
        ai = S.object({
            emailAddress: S.optional(S.nullable(S.string()))
        }),
        al = async () => {
            let e = await T.get((0, D.getPageBaseUrls)().authApi.withPath("/v2/metadata"), ar, {
                credentials: "include"
            }).getOrNull();
            if (e?.IsEmailUpsellAtLogoutEnabled !== !0) return !1;
            let t = await T.get(N.Url.parse(`https://accountsettings.${(0,D.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath("/v1/email"), ai, {
                credentials: "include"
            }).getOrNull();
            return null != t && !t.emailAddress
        }, as = e => N.Url.parse(`https://notifications.${(0,D.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(e), ao = () => T.get(as("/v2/stream-notifications/unread-count"), S.object({
            unreadNotifications: S.number()
        }), {
            credentials: "include"
        }).map(e => {
            let {
                unreadNotifications: t
            } = e;
            return t
        }).getOrThrow(), ac = () => T.postUntyped(as("/v2/stream-notifications/clear-unread"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(), ad = (e, t) => {
            let a, n = !0,
                r = () => {
                    t()
                };
            return (0, k.getRealtimeClient)().then(t => {
                n && null != t && (t.Subscribe(e, r), a = () => {
                    t.Unsubscribe(e, r)
                })
            }), () => {
                n = !1, a?.()
            }
        }, au = S.object({
            displayName: S.string(),
            hasVerifiedBadge: S.boolean()
        }), am = e => (0, P.useQuery)({
            queryKey: ["navigation-user", e],
            queryFn: () => T.get(N.Url.parse(`https://users.${(0,D.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}`), au, {
                credentials: "include"
            }).getOrThrow(),
            enabled: null != e,
            staleTime: 1 / 0
        }).data, ag = e => am(e.id)?.displayName ?? e.displayName ?? "", ap = e => am(e.id)?.hasVerifiedBadge ?? e.hasVerifiedBadge, af = S.object({
            access: S.string()
        }), ah = S.object({
            eligibility: S.union([S.string(), S.number()])
        }), aI = new Map([
            ["Invalid", "Invalid"],
            ["Eligible", "Eligible"],
            ["Ineligible", "Ineligible"],
            [0, "Invalid"],
            [1, "Eligible"],
            [2, "Ineligible"]
        ]), av = S.object({
            referrals: S.array(S.object({
                senderUserId: S.union([S.number(), S.string()])
            }))
        }), aA = S.object({
            prefix: S.string(),
            algorithmName: S.string(),
            entries: S.array(S.object({
                type: S.union([S.literal(0), S.literal(1), S.literal(2)]),
                score: S.number(),
                universeId: S.number(),
                canonicalTitle: S.nullable(S.string()),
                thumbnailUrl: S.nullable(S.string()),
                searchQuery: S.string(),
                trendingSearchStartDateTime: S.nullable(S.string())
            }))
        }), aE = S.object({
            Args: S.object({
                Prefix: S.string(),
                Limit: S.number(),
                Algo: S.nullable(S.string())
            }),
            Data: S.array(S.object({
                Query: S.string(),
                Score: S.number()
            }))
        }), ay = new AbortController, ab = () => (ay.abort(), (ay = new AbortController).signal), aC = e => T.get((0, D.getPageBaseUrls)().apiGateway.withPath(`/games-autocomplete/v1/get-suggestion/${encodeURIComponent(e.toLowerCase())}`), aA, {
            credentials: "include",
            signal: ab()
        }).getOrThrow(), aw = (e, t, a, n, r) => {
            var i;
            let l, s;
            return T.get((r ? (0, D.getPageBaseUrls)().apiGateway : (0, D.getPageBaseUrls)().apiGatewayCdn).withPath("/autocomplete-avatar/v2/suggest").withSearchParams({
                prefix: e.toLowerCase(),
                limit: String(a),
                lang: t,
                q: n
            }), aE, {
                credentials: "include",
                signal: (i = ab(), l = new AbortController, s = setTimeout(() => {
                    l.abort(new DOMException("The request timed out.", "TimeoutError"))
                }, 5e3), i.addEventListener("abort", () => {
                    clearTimeout(s), l.abort(i.reason)
                }, {
                    once: !0
                }), l.signal)
            }).getOrThrow()
        }, ax = e => e instanceof _.AbortError && "Abort" === e.cause.code, aP = e => {
            let {
                universeId: t,
                onLoad: a
            } = e;
            return (0, b.jsx)(R.Thumbnail2d, {
                targetId: t,
                type: "GameIcon",
                size: "150x150",
                format: "jpeg",
                containerClassName: "thumbnail-icon",
                onLoad: a
            })
        }, aS = e => {
            let {
                userId: t,
                altName: a,
                containerClass: n
            } = e;
            return (0, b.jsx)(R.Thumbnail2d, {
                targetId: t,
                type: "AvatarHeadShot",
                altName: a,
                containerClassName: n,
                includeProfileFrame: !0
            })
        }, aT = () => {
            let {
                data: e = !1
            } = (0, P.useQuery)(tX);
            return e
        };
    e.s(["default", 0, function(e) {
        let {
            user: t,
            location: a,
            isPlusMember: n,
            ageBadgeControl: r,
            showUncheckedBadge: i,
            pageName: l,
            isReferralRolloutEnabled: s,
            isTopNavDownloadEnabled: o,
            isTopSearchResultsEnabled: c,
            serverHints: d
        } = e;
        return (0, b.jsx)(tW, {
            user: t,
            location: a,
            serverHints: d,
            ageBadgeControl: r,
            showUncheckedBadge: i,
            getIntAuthCompliancePolicy: tQ,
            getNavigationHeaderBehavior: tY,
            getFriendRequestCount: tJ,
            getMessageUnreadCount: t0,
            logLeftNavExposure: tk,
            logTopNavDownloadExposure: tj,
            getTradeInboundCount: t1,
            getUserCurrency: t8,
            getCreditBalanceForNavigation: t5,
            getRobuxBadge: t9,
            isTopNavDownloadEnabled: () => o,
            getIsTopSearchResultsEnabled: () => c,
            logTopSearchResultsExposure: t$,
            logout: t4,
            getAccountSwitcherEnabled: aa,
            getLogoutPromptsServiceEnabled: an,
            shouldShowLegacyEmailUpsell: al,
            getNotificationUnreadCount: ao,
            clearNotificationUnread: ac,
            subscribeRealTime: ad,
            AvatarHeadshot: aS,
            useLiveUserNameForDisplay: ag,
            useHasVerifiedBadge: ap,
            useStreamedValue: w.use,
            useIsPlusBadgeEnabled: aT,
            isReferralRolloutEnabled: s,
            usePlusStatus: e => ((e, t, a, n) => {
                let r = e && !t,
                    {
                        data: i,
                        isPending: l
                    } = (0, P.useQuery)({
                        queryKey: ["plus-referrals", "viewer-subscription"],
                        enabled: r,
                        queryFn: () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/access-management/v1/upsell-feature-access").withSearchParams({
                            featureName: "IsRobloxPlusSubscribed",
                            namespace: "subscriptions/PlusSubscription"
                        }), af, {
                            credentials: "include"
                        }).map(e => {
                            let {
                                access: t
                            } = e;
                            return "Granted" === t
                        }).getOrThrow(),
                        staleTime: 1 / 0
                    }),
                    s = t || !0 === i,
                    o = r && l,
                    {
                        data: c
                    } = (0, P.useQuery)({
                        queryKey: ["plus-referrals", "sender-eligibility"],
                        enabled: a && s,
                        queryFn: async () => {
                            let e = await n;
                            return null != e ? aI.get(e) : T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/subscriptions/v2/referral-eligibility"), ah, {
                                credentials: "include"
                            }).map(e => {
                                let {
                                    eligibility: t
                                } = e;
                                return aI.get(t)
                            }).getOrThrow()
                        },
                        staleTime: 1 / 0
                    }),
                    {
                        data: d
                    } = (0, P.useQuery)({
                        queryKey: ["plus-referrals", "pending-referrer"],
                        enabled: a && e && !o && !s,
                        queryFn: () => T.get((0, D.getPageBaseUrls)().apiGateway.withPath("/subscriptions/v2/referrals").withSearchParams({
                            Status: "1",
                            PageSize: "5"
                        }), av, {
                            credentials: "include"
                        }).map(e => {
                            let {
                                referrals: t
                            } = e, a = t.at(0);
                            return void 0 === a ? null : String(a.senderUserId)
                        }).getOrNull(),
                        staleTime: 1 / 0
                    });
                return {
                    isPlusSubscriber: s,
                    isPlusStatusLoading: o,
                    senderEligibility: c,
                    pendingReferrerId: d ?? void 0
                }
            })(null != t, n, e, d.plusReferralEligibilityStream),
            getGamesAutocompleteSuggestions: aC,
            getAvatarAutocompleteSuggestions: aw,
            isSearchRequestCancelled: ax,
            getInternalPageName: () => l,
            getLocale: L.getLocale,
            GameIconThumbnail: aP,
            notificationStreamTransport: th,
            notificationStreamHost: tx,
            captureNotificationStreamError: (e, t) => {
                (0, x.captureException)(e, t)
            },
            searchLanding: tK.searchLandingCapability
        })
    }], 776771)
}, 767970, e => {
    "use strict";
    var t = e.i(371847),
        a = e.i(360702),
        n = e.i(883355),
        r = e.i(418568);
    let i = a.AsyncResult.fn(async e => {
        if (!0 !== navigator.globalPrivacyControl) return (0, a.ok)(null);
        let {
            gpcVersion: t,
            cooldownPeriodInMs: i,
            cooldownPeriodFuzzyInMs: l
        } = await (0, r.getGlobalPrivacyControlPolicy)().getOrDefault({
            gpcVersion: 0,
            cooldownPeriodInMs: 864e5,
            cooldownPeriodFuzzyInMs: 864e5
        }), s = n.getItem("globalPrivacyControl");
        if (s?.version === 0)
            if (s.data.gpcVersion === t) {
                let t = s.data.nextSync[e];
                if (null != t && Date.now() < t) return (0, a.ok)(null)
            } else s.data.nextSync = {};
        return (0, r.postGlobalPrivacyControl)().andThen(() => {
            if (null != s && 0 !== s.version) return (0, a.err)(new n.LocalStorageWriteError({
                code: "PageRefreshNeeded"
            }));
            let r = Date.now(),
                o = s?.data.nextSync ?? {};
            o[e] = r + i + Math.floor(Math.random() * l);
            let c = Object.entries(o).filter(e => {
                let [, t] = e;
                return r < t
            });
            c.length > 100 && (c = c.sort((e, t) => e[1] - t[1]).slice(-100));
            let d = {
                gpcVersion: t,
                nextSync: Object.fromEntries(c)
            };
            return n.setItem("globalPrivacyControl", {
                version: 0,
                data: d
            })
        })
    });
    e.s(["default", 0, function(e) {
        let {
            userId: a
        } = e;
        return (0, t.useEffect)(() => {
            i(a)
        }, [a]), null
    }], 767970)
}, 916089, e => {
    "use strict";
    var t = e.i(809804);
    let a = (0, e.i(865581).default)(() => e.A(705367), {
        loadableGenerated: {
            modules: [618391]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, t.jsx)(a, {})
    }])
}, 207963, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(865581),
        n = e.i(432464);
    let r = (0, a.default)(() => e.A(123968), {
        loadableGenerated: {
            modules: [83371]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function(e) {
        let {
            username: a,
            isUserUnder13: i
        } = e;
        return (0, t.jsx)(n.ErrorBoundary, {
            children: (0, t.jsx)(r, {
                username: a,
                isUserUnder13: i
            })
        })
    }])
}, 696717, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(865581),
        n = e.i(432464);
    let r = (0, a.default)(() => e.A(780837), {
        loadableGenerated: {
            modules: [815582]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, t.jsx)(n.ErrorBoundary, {
            children: (0, t.jsx)(r, {})
        })
    }])
}, 879809, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(865581),
        r = e.i(165188),
        i = e.i(357355),
        l = e.i(270784),
        s = e.i(460987),
        o = e.i(200643),
        c = e.i(175067),
        d = e.i(519003),
        u = e.i(981498),
        m = e.i(57099);
    let g = e => {
        let t, a = (t = i.window, t?.Roblox?.Hybrid?.Game),
            n = a?.launchGame;
        return null == n ? null : new Promise(t => {
            n.call(a, e, () => {
                t()
            })
        })
    };
    e.i(350223);
    var p = e.i(874296);
    e.i(723941), p.object({
        RobloxLocale: p.nullable(p.string()),
        GameLocale: p.nullable(p.string()),
        IsDuarAutoOptInEnabled: p.boolean(),
        IsDuarOptOutDisabled: p.boolean()
    });
    let f = (0, n.default)(() => e.A(593401), {
            loadableGenerated: {
                modules: [518661]
            },
            ssr: !1
        }),
        h = (0, n.default)(() => e.A(715216), {
            loadableGenerated: {
                modules: [142742]
            },
            ssr: !1
        }),
        I = (0, n.default)(() => e.A(932954), {
            loadableGenerated: {
                modules: [233080]
            },
            ssr: !1
        }),
        v = e => (0, d.getPageBaseUrls)().wwwRoblox.withPath(e).toString();
    e.s(["default", 0, function(e) {
        let {
            settings: n,
            userId: d,
            osName: p,
            isInApp: A
        } = e, [E, y] = (0, a.useState)(null), [b, C] = (0, a.useState)(!1), [w, x] = (0, a.useState)(!1), P = (0, a.useRef)(null), S = (0, a.useRef)(null);
        (0, a.useEffect)(() => {
            let e = {
                    placeLauncherUrl: v("/Game/PlaceLauncher.ashx"),
                    robloxLocale: n.RobloxLocale ?? "",
                    gameLocale: n.GameLocale ?? "",
                    isDuarAutoOptInEnabled: n.IsDuarAutoOptInEnabled,
                    isDuarOptOutDisabled: n.IsDuarOptOutDisabled
                },
                t = (0, s.createGameLauncher)({
                    getConfig: () => e,
                    getBrowserTrackerId: l.getBrowserTrackerId,
                    isAuthenticated: () => null != d,
                    getUserId: () => d,
                    onEvent: (e, t) => {
                        "startClientAttempted" === e && (0, u.trackAppShellCounter)("GameLaunch", {
                            outcome: "attempted"
                        }), (0, m.logGameLaunchEvent)(p, e, t)
                    },
                    onLaunchStarted: (e, t) => {
                        y({
                            params: e,
                            launch: t
                        })
                    },
                    onLaunchSucceeded: () => {
                        (0, u.trackAppShellCounter)("GameLaunch", {
                            outcome: "succeeded"
                        })
                    },
                    onLaunchFailed: e => {
                        (0, u.trackAppShellCounter)("GameLaunch", {
                            outcome: "failed"
                        }), console.error(e), C(!0)
                    },
                    onGuestLaunch: () => {
                        x(!0)
                    },
                    ...A ? {
                        launchInApp: g
                    } : {}
                });
            return P.current = t, (0, c.setGameLauncher)(t), () => {
                P.current = null, (0, c.setGameLauncher)(null)
            }
        }, [n, d, p, A]);
        let T = async e => {
            null != e.placeId && i.window?.localStorage.removeItem("ref_info"), P.current?.beginInstall(e);
            let t = S.current;
            if (null == t || null == i.window) return;
            if ("launchMode" in e && (0, o.isStudioLaunchMode)(e.launchMode)) {
                t.src = v("/download/studio"), y(null);
                return
            }
            t.referrerPolicy = "no-referrer";
            let a = i.window.location.href;
            t.src = `${v("/download/client")}${await (0,r.getInstallerDeeplinkQueryParams)(a)}`
        };
        return (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("iframe", {
                ref: S,
                hidden: !0,
                title: "Roblox installer"
            }), null == E ? null : (0, t.jsx)(f, {
                download: () => T(E.params),
                launchGame: E.launch,
                unmount: () => {
                    y(null)
                }
            }), b ? (0, t.jsx)(h, {
                unmount: () => {
                    C(!1)
                }
            }) : null, w ? (0, t.jsx)(I, {
                unmount: () => {
                    x(!1)
                }
            }) : null]
        })
    }], 879809)
}, 778764, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(744420);
    e.s(["default", 0, function(e) {
        let {
            script: r,
            nonce: i
        } = e, l = (0, a.useRef)(!1);
        return (0, n.useServerInsertedHTML)(() => {
            if (!l.current) return l.current = !0, (0, t.jsx)("script", {
                nonce: i,
                children: r
            }, "roblox-hybrid")
        }), null
    }])
}, 218963, e => {
    "use strict";
    var t = e.i(371847),
        a = e.i(357355);
    let n = {
            "Roblox.Friendship.FriendRequestSent": "friendRequestSent",
            "Roblox.Messages.MessageSent": "privateMessageSent",
            "Roblox.Settings.PushEnabledOnDevice": "enableAuthorizationForUser"
        },
        r = e => {
            let t, n = (t = a.window, t?.Roblox?.Hybrid?.Push),
                {
                    supports: r,
                    pushPermissionTrigger: i
                } = n ?? {};
            if (null != r && null != i) try {
                r.call(n, "pushPermissionTrigger", t => {
                    t && i.call(n, e)
                })
            } catch {}
        };
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            let e = a.document;
            if (null == e) return;
            let t = Object.entries(n).map(t => {
                let [a, n] = t, i = () => {
                    r(n)
                };
                return e.addEventListener(a, i), [a, i]
            });
            return () => {
                t.forEach(t => {
                    let [a, n] = t;
                    e.removeEventListener(a, n)
                })
            }
        }, []), null
    }, "pushPermissionActions", 0, n, "sendPushPermissionTrigger", 0, r])
}, 594841, e => {
    "use strict";
    var t = e.i(809804);
    let a = (0, e.i(865581).default)(() => e.A(373322), {
        loadableGenerated: {
            modules: [775300]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, t.jsx)(a, {})
    }])
}, 930, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(285586);
    e.s(["default", 0, function(e) {
        let {
            pageName: r
        } = e;
        return (0, a.useEffect)(() => {
            null != r && (0, n.setTag)("internal-page-name", r)
        }, [r]), null == r ? null : (0, t.jsx)("meta", {
            name: "page-meta",
            "data-internal-page-name": r
        })
    }])
}, 214795, e => {
    "use strict";
    var t = e.i(371847),
        a = e.i(763170),
        n = e.i(889375),
        r = e.i(981498);
    let i = [2e3, 8e3, 2e4, 6e4];
    e.s(["default", 0, function(e) {
        let {
            pageName: l
        } = e;
        return (0, t.useEffect)(() => {
            let e = new AbortController,
                {
                    signal: t
                } = e;
            return (async () => {
                for (let [e, s] of i.entries()) {
                    if (await (0, a.abortableTimeout)(s, t), t.aborted) break;
                    {
                        let t = `heartbeat${e+1}`;
                        (0, n.sendEvent)("pageHeartbeat", t), (0, r.trackAppShellCounter)("PageHeartbeat", {
                            page: l ?? "unknown",
                            beat: t
                        })
                    }
                }
            })(), () => {
                e.abort()
            }
        }, [l]), null
    }])
}, 8888, e => {
    "use strict";
    let t, a;
    var n = e.i(371847),
        r = e.i(777734),
        i = e.i(357355),
        l = e.i(126392),
        s = e.i(683740),
        o = e.i(860430),
        c = e.i(84523),
        d = e.i(288014);
    let u = (0, o.fileDesc)("ChtldmVudC91c2VyX2V2ZW50X2Jhc2UucHJvdG8SBWV2ZW50It4HCg1Vc2VyRXZlbnRCYXNlEiUKB3VzZXJfaWQYASABKANCD5K+kgED4D4Bmr6SAQIIAUgAiAEBEiYKCHVzZXJfa2V5GAIgASgJQg+SvpIBA6g/AZq+kgECGAFIAYgBARIgCgljbGllbnRfaXAYAyABKAlCCJK+kgED6D4BSAKIAQESIQoKdXNlcl9hZ2VudBgEIAEoCUIIkr6SAQOgPwFIA4gBARInChBwbGF0Zm9ybV90eXBlX2lkGAUgASgDQgiSvpIBA+A/AUgEiAEBEikKEmJyb3dzZXJfdHJhY2tlcl9pZBgGIAEoA0IIkr6SAQPQPgFIBYgBARIoChFpc190cnVzdGVkX3NvdXJjZRgHIAEoCEIIkr6SAQOwPwFIBogBARIiCgt1c2VyX29yaWdpbhgIIAEoCUIIkr6SAQPYPwFIB4gBARIdCgZ0YXJnZXQYCSABKAlCCJK+kgEDiH0BSAiIAQESIQoKZXZlbnRfdHlwZRgKIAEoCUIIkr6SAQOQfQFICYgBARIfCghhcHBfbmFtZRgLIAEoCUIIkr6SAQO4PwFICogBARIxChtpbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHMYDCABKANCB4q+kgECCAFIC4gBARJEChFldmVudF9zdHJlYW1fdGFncxgNIAMoCzIpLmV2ZW50LlVzZXJFdmVudEJhc2UuRXZlbnRTdHJlYW1UYWdzRW50cnkSJgoPYXV0aF9zZXNzaW9uX2lkGA4gASgJQgiSvpIBA8A/AUgMiAEBEicKEGh0dHBfZmluZ2VycHJpbnQYDyABKAlCCJK+kgEDyD8BSA2IAQESJgoPdGxzX2ZpbmdlcnByaW50GBAgASgJQgiSvpIBA9A/AUgOiAEBGjYKFEV2ZW50U3RyZWFtVGFnc0VudHJ5EgsKA2tleRgBIAEoCRINCgV2YWx1ZRgCIAEoCToCOAFCCgoIX3VzZXJfaWRCCwoJX3VzZXJfa2V5QgwKCl9jbGllbnRfaXBCDQoLX3VzZXJfYWdlbnRCEwoRX3BsYXRmb3JtX3R5cGVfaWRCFQoTX2Jyb3dzZXJfdHJhY2tlcl9pZEIUChJfaXNfdHJ1c3RlZF9zb3VyY2VCDgoMX3VzZXJfb3JpZ2luQgkKB190YXJnZXRCDQoLX2V2ZW50X3R5cGVCCwoJX2FwcF9uYW1lQh4KHF9pbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHNCEgoQX2F1dGhfc2Vzc2lvbl9pZEITChFfaHR0cF9maW5nZXJwcmludEISChBfdGxzX2ZpbmdlcnByaW50QjBaLmdpdGh1Yi5yYnguY29tL3JvYmxveC9zY2hlbWEtcHJvdG9nZW4vZ28vZXZlbnRiBnByb3RvMw", [d.file_event_event_field_options]);
    var m = e.i(861856);
    let g = (0, o.fileDesc)("CiBldmVudHN0cmVhbS93ZWIvd2ViX3ZpdGFscy5wcm90bxIXZXZlbnRzdHJlYW0uZXZlbnRpbmdlc3QitQUKCVdlYlZpdGFscxInCg9sb2NhbF90aW1lc3RhbXAYASABKAlCCaK+kgEECgJsdEgAiAEBEi0KD3VzZXJfZXZlbnRfYmFzZRgCIAEoCzIULmV2ZW50LlVzZXJFdmVudEJhc2USHgoEcGFnZRgDIAEoCUILor6SAQYKBHBhZ2VIAYgBARIcCgN1cmwYBCABKAlCCqK+kgEFCgN1cmxIAogBARIfCgZsY3BfbXMYBSABKAFCCqK+kgEFCgNsY3BIA4gBARIfCgZmY3BfbXMYBiABKAFCCqK+kgEFCgNmY3BIBIgBARIhCgd0dGZiX21zGAcgASgBQguivpIBBgoEdHRmYkgFiAEBEhwKA2NscxgIIAEoAUIKor6SAQUKA2Nsc0gGiAEBEh8KBmlucF9tcxgJIAEoAUIKor6SAQUKA2lucEgHiAEBEjMKD3JlbmRlcl9wbGF0Zm9ybRgKIAEoCUIVor6SARAKDnJlbmRlclBsYXRmb3JtSAiIAQE6ygHK/JIBIwoMaW5nZXN0X3Byb3RvEgp3ZWJfdml0YWxzIgdkcyxob3Vy2vySAQYIiCcQgATi/JIBUCIDd3d3OjMKBFVzZXISDUNvbnN1bWVyIEFwcHMaGVBsYXRmb3JtcyAtIFdlYiAmIEJhY2tlbmQguRNCCyNjcC1iYWNrZW5kSgdQSDNQS01Y6vySATYKIGV2ZW50c3RyZWFtL3dlYi93ZWJfdml0YWxzLnByb3RvEhAKA3d3dxIJd2ViVml0YWxzGAf6/JIBAggBQhIKEF9sb2NhbF90aW1lc3RhbXBCBwoFX3BhZ2VCBgoEX3VybEIJCgdfbGNwX21zQgkKB19mY3BfbXNCCgoIX3R0ZmJfbXNCBgoEX2Nsc0IJCgdfaW5wX21zQhIKEF9yZW5kZXJfcGxhdGZvcm1COlo4Z2l0aHViLnJieC5jb20vcm9ibG94L3NjaGVtYS1wcm90b2dlbi9nby9ldmVudHN0cmVhbS93ZWJiBnByb3RvMw", [d.file_event_event_field_options, u, m.file_eventstream_core_hive_table_message_options]),
        p = (0, c.messageDesc)(g, 0);
    var f = e.i(704908),
        h = e.i(559659),
        I = e.i(358239);
    let v = (0, h.createFireTelemetryHistogram)("WWW_PageTelemetry", {}),
        A = {
            ServerList: .001,
            Home: .003,
            Profile: .003,
            GameDetail: .004,
            Friends: .004,
            Settings: .006,
            Login: .015,
            GroupDetails: .015,
            LeanerRobuxRedesignModel: .02,
            robuxRedesign: .025,
            ConfigurePrivateServer: .025,
            Avatar: .025,
            Support: .1,
            GroupSearch: .1,
            VerifyEmail: .1,
            NotApproved: .1,
            PostPurchase: .1,
            CrossDeviceLoginConfirmCode: .15,
            PreAuthLanding_NonAPAC: .15,
            RefundAgreementPage: .15,
            MobileAppCreateAccount: .15,
            PaymentMethods: .15,
            ShopGiftCards: .2,
            VirtualEventDetails: .2,
            BundleDetail: .25,
            SecurityFeedback: .25,
            Redeem: .25,
            giftCardsLanding: .5,
            PreAuthLanding_Three_Sorts: .5,
            Create_Community: .5,
            SafetySupportPage: .5,
            CreditCardVerificationPage: .5,
            ModerationPortalPage: 1,
            Abuse_Report_Platform: 1,
            AccountSwitcherIframe: 1,
            AvatarUpsell: 1,
            BraintreePayment: 1,
            GiftingProducts: 1,
            LoginRedirect: 1,
            LookDetail: 1,
            NativeAdsList: 1,
            NuveiPayment: 1,
            PreAuthLanding: 1,
            PreAuthLanding_APAC: 1,
            ResetPassword: 1,
            SecurityNotification: 1,
            Sitemap: 1,
            SongDetails: 1,
            SupportCenter: 1,
            SupportedBrowsers: 1,
            XsollaPayment: 1,
            SduiLandingPage_action: 1,
            SduiLandingPage_adventure: 1,
            SduiLandingPage_education: 1,
            SduiLandingPage_first_person_shooters: 1,
            SduiLandingPage_horror: 1,
            SduiLandingPage_party_casual: 1,
            SduiLandingPage_puzzle: 1,
            SduiLandingPage_roleplaying_games: 1,
            SduiLandingPage_shooter: 1,
            SduiLandingPage_simulation: 1,
            SduiLandingPage_social: 1,
            SduiLandingPage_sports: 1,
            SduiLandingPage_strategy: 1,
            SduiLandingPage_survival: 1,
            SduiLandingPage_the_hunt_roblox_20: 1
        },
        E = /[^A-Za-z0-9_]/g,
        y = {
            ttfb: "TTFB",
            fcp: "FCP",
            lcp: "LCP",
            inp: "INP",
            cls: "CLS",
            interactive: "Interactive",
            paintToInteractive: "PaintToInteractive"
        };
    var b = e.i(245837);
    let C = () => ({
            started: !1,
            pageName: void 0,
            measurements: {},
            hydratedAt: void 0,
            sent: !1
        }),
        w = C(),
        x = e => t => {
            w.measurements[e] = {
                value: t.value
            }
        };
    e.s(["default", 0, function(e) {
        let {
            pageName: o
        } = e;
        return (0, n.useEffect)(() => {
            w.started || (w.started = !0, w.pageName = o, w.hydratedAt = i.document?.visibilityState !== "hidden" || "prerendering" in i.document && !0 === i.document.prerendering ? performance.now() : void 0, (0, r.onLCP)(x("lcp")), (0, r.onFCP)(x("fcp")), (0, r.onTTFB)(x("ttfb")), (0, r.onCLS)(x("cls")), (0, r.onINP)(x("inp")))
        }, []), (0, n.useEffect)(() => {
            let e = () => {
                "hidden" === document.visibilityState && (() => {
                    if (w.sent) return;
                    w.sent = !0;
                    let {
                        measurements: e,
                        hydratedAt: n
                    } = w, r = function(e) {
                        if (null != e.ttfb || 0 === Object.keys(e).length || "u" < typeof performance) return;
                        let [t] = performance.getEntriesByType("navigation");
                        if (t && t.responseStart > 0) {
                            let e = t.activationStart ?? 0;
                            return {
                                value: Math.max(t.responseStart - e, 0)
                            }
                        }
                    }(e);
                    r && (e.ttfb = r);
                    let i = e.fcp?.value;
                    if (void 0 !== n && void 0 !== i) {
                        let t = (e => {
                            let [t] = performance.getEntriesByType("navigation");
                            return Math.max(e - (null != t && "activationStart" in t && "number" == typeof t.activationStart ? t.activationStart : 0), 0)
                        })(n);
                        e.interactive = {
                            value: t
                        }, i <= t && (e.paintToInteractive = {
                            value: t - i
                        })
                    }! function(e, n, r, i, l, o) {
                        if (!n) return;
                        let c = n.lcp?.value,
                            d = n.fcp?.value,
                            u = n.ttfb?.value,
                            m = n.cls?.value,
                            g = n.inp?.value;
                        if ([c, d, u, m, g].some(e => "number" == typeof e)) try {
                            ((null == t || a !== e) && (t = new f.EventStreamClient({
                                baseUrl: e
                            }), a = e), t).sendEvent(p, {
                                    localTimestamp: new Date().toISOString(),
                                    userEventBase: {
                                        userId: function(e) {
                                            if (null != e) return "bigint" == typeof e ? e : ("number" == typeof e ? (0, s.bigIntFromNumber)(e) : (0, s.parseBigInt)(e)) ?? void 0
                                        }(r)
                                    },
                                    page: i,
                                    url: window.location.href,
                                    lcpMs: c,
                                    fcpMs: d,
                                    ttfbMs: u,
                                    cls: m,
                                    inpMs: g,
                                    renderPlatform: o
                                }).catch(() => {}),
                                function(e, t, a) {
                                    if (!e) return;
                                    let n = (void 0 === t || "" === t ? "Unknown" : t).replace(E, "_");
                                    if (Math.random() >= (A[n] ?? .05)) return;
                                    let {
                                        appType: r,
                                        browser: i,
                                        deviceType: l,
                                        operatingSystem: s
                                    } = (0, I.getDeviceClient)(), o = {
                                        appType: r,
                                        browser: i,
                                        host: a,
                                        deviceType: l,
                                        os: s
                                    }, c = !1;
                                    for (let [t, a] of Object.entries(y)) {
                                        let r = e[t]?.value;
                                        "number" == typeof r && (v(`PagePerf_${a}_${n}`, o, r), c = !0)
                                    }
                                    c && (0, h.flushTelemetryHistograms)()
                                }(n, l, o)
                        } catch (e) {
                            console.error("[PERF] Failed to send web vitals:", e)
                        }
                    }(b.default.apiGatewayUrl, e, (0, l.getCurrentUser)()?.id, o, w.pageName, "nextjs")
                })()
            };
            return document.addEventListener("visibilitychange", e), () => {
                document.removeEventListener("visibilitychange", e)
            }
        }, [o]), null
    }, "resetDocumentLoadForTests", 0, () => {
        w = C()
    }], 8888)
}, 967069, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(526005),
        n = e.i(708923),
        r = e.i(69134),
        i = e.i(386650),
        l = e.i(587541),
        s = e.i(690255),
        o = e.i(801827),
        c = e.i(360702),
        d = e.i(883355),
        u = e.i(646424),
        m = e.i(519003);
    e.i(350223);
    var g = e.i(874296);
    let p = g.object({
            cooldownPeriodInMs: g.number()
        }),
        f = g.object({
            id: g.string(),
            agreementType: g.string(),
            clientType: g.literal(["Web"]),
            regulationType: g.string(),
            displayUrl: g.string(),
            agreementBodyText: g.nullish(g.string()),
            action: g.optional(g.string())
        }),
        h = g.array(f),
        I = c.AsyncResult.fn(async e => {
            let t = d.getItem("userAgreements");
            if (t?.version === 0) {
                let a = t.data[e];
                if (null != a) {
                    let {
                        cooldownPeriodInMs: e
                    } = await u.get((0, m.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-agreements-policy"), p, {
                        credentials: "include"
                    }).getOrDefault({
                        cooldownPeriodInMs: 864e5
                    });
                    if (Date.now() < a + e) return (0, c.ok)([])
                }
            }
            return u.get((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/agreements-resolution/web"), h, {
                credentials: "include"
            }).inspect(a => {
                if (0 === a.length && (null == t || 0 === t.version)) {
                    let a = t?.data ?? {};
                    a[e] = Date.now();
                    let n = Object.entries(a);
                    n.length > 100 && (n = n.sort((e, t) => e[1] - t[1]).slice(-100)), d.setItem("userAgreements", {
                        version: 0,
                        data: Object.fromEntries(n)
                    })
                }
            })
        }),
        v = {
            TermsOfService: "Modal.Agreement.TermsOfService",
            PrivacyPolicy: "Modal.Agreement.PrivacyPolicy",
            RiderTerms: "Modal.Agreement.RiderTerms",
            ChildrenPrivacyPolicy: "Modal.Agreement.ChildrenPrivacyPolicy"
        };
    e.s(["default", 0, function(e) {
        let {
            userId: c
        } = e, d = (0, o.useTranslations)("CommonUI.UserAgreements"), {
            data: g
        } = (0, n.useQuery)({
            queryKey: ["outstanding-user-agreements", c],
            queryFn: () => I(c).getOrThrow(),
            staleTime: 1 / 0
        }), p = (0, a.useMutation)({
            mutationFn: e => {
                let t;
                return (t = {
                    acceptances: e.map(e => {
                        let {
                            id: t
                        } = e;
                        return t
                    }).map(e => ({
                        agreementId: e
                    }))
                }, u.postUntyped((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/acceptances"), t, {
                    credentials: "include"
                })).getOrThrow()
            }
        }), f = g?.find(e => null != e.agreementBodyText)?.agreementBodyText;
        return null == g || 0 === g.length || p.isSuccess ? null : (0, t.jsx)(i.Dialog, {
            open: !0,
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            children: (0, t.jsxs)(i.DialogContent, {
                children: [(0, t.jsxs)(i.DialogBody, {
                    className: "flex flex-col items-start gap-medium",
                    children: [(0, t.jsx)(i.DialogTitle, {
                        className: "text-heading-large content-emphasis",
                        children: d("Modal.Title")
                    }), (0, t.jsx)("p", {
                        className: "text-body-large content-default",
                        children: f ?? d("Modal.Body")
                    }), (0, t.jsx)("ul", {
                        className: "flex flex-col gap-medium",
                        children: g.map(e => {
                            let {
                                id: a,
                                agreementType: n,
                                displayUrl: r
                            } = e;
                            return l.Url.parse(r).map(e => (0, t.jsx)("li", {
                                children: (0, t.jsx)(s.Link, {
                                    href: e,
                                    target: "_blank",
                                    rel: "noreferrer",
                                    className: "text-body-large content-link",
                                    children: Object.hasOwn(v, n) ? d(v[n]) : r
                                })
                            }, a)).getOrNull()
                        })
                    })]
                }), (0, t.jsx)(i.DialogFooter, {
                    className: "flex",
                    children: (0, t.jsx)(r.Button, {
                        variant: "Emphasis",
                        size: "Medium",
                        className: "fill basis-0",
                        isDisabled: p.isPending,
                        onClick: () => {
                            p.isPending || p.mutate(g)
                        },
                        children: d("Modal.Agree")
                    })
                })]
            })
        })
    }], 967069)
}, 931637, e => {
    "use strict";
    let t;
    var a = e.i(809804),
        n = e.i(910030),
        r = e.i(391855),
        i = e.i(784859);
    let l = () => new n.QueryClient({
        defaultOptions: {
            queries: {
                retry: !1
            }
        }
    });
    e.s(["default", 0, function(e) {
        let {
            children: n
        } = e;
        return (0, a.jsx)(r.QueryClientProvider, {
            client: i.isServer ? l() : t ??= l(),
            children: n
        })
    }])
}, 180158, e => {
    "use strict";
    var t = e.i(809804);
    let a = (0, e.i(371847).createContext)(null);
    e.s(["default", 0, function(e) {
        let {
            appMode: n,
            children: r
        } = e;
        return (0, t.jsx)(a.Provider, {
            value: n,
            children: r
        })
    }], 180158)
}]);

//# debugId=f1ea0e62-9d0e-b702-614d-4dc92ee4a8b0
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0wy51pm-9g4c5.js.map