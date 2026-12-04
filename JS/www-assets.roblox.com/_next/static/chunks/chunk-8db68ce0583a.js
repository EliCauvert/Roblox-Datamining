;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "9b8e897e-b0f4-c724-f7e0-903403196c76")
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
    let p = (0, o.default)(() => e.A(31611), {
            loadableGenerated: {
                modules: [358424]
            }
        }),
        g = "{privacyPolicyLink}";

    function h(e) {
        let {
            cookiePolicy: n,
            onClose: r
        } = e, [i, l] = (0, a.useState)(!1), {
            wwwRoblox: o
        } = (0, u.usePageBaseUrls)(), h = (0, d.useTranslations)("Feature.Tracking"), b = (0, d.useTranslations)("CommonUI.Controls"), f = h("Description.CookieBannerContent", {
            privacyPolicyLink: g
        }), A = f.indexOf(g), I = e => {
            (0, s.setUserConsent)(e, n.NonEssentialCookieList), r()
        };
        return (0, t.jsxs)("div", {
            className: "sticky bottom-[0] [z-index:1] bg-surface-100",
            children: [(0, t.jsxs)("div", {
                className: "flex flex-col gap-small padding-large",
                children: [(0, t.jsxs)("p", {
                    className: "text-body-medium content-default",
                    children: [f.substring(0, A), (0, t.jsx)(m.Link, {
                        href: o.withPath("/info/privacy"),
                        target: "_blank",
                        rel: "noreferrer",
                        className: "content-link",
                        children: h("Description.PrivacyPolicy")
                    }), f.substring(A + g.length)]
                }), (0, t.jsxs)("div", {
                    className: "flex justify-between",
                    children: [(0, t.jsx)(c.Button, {
                        variant: "Link",
                        onClick: () => {
                            l(!0)
                        },
                        children: h("Action.SetCookieOptions")
                    }), (0, t.jsxs)("div", {
                        className: "flex gap-large",
                        children: [(0, t.jsx)(c.Button, {
                            variant: "Standard",
                            onClick: () => {
                                I([])
                            },
                            children: b("Action.DeclineAll")
                        }), (0, t.jsx)(c.Button, {
                            variant: "Emphasis",
                            onClick: () => {
                                I(n.NonEssentialCookieList)
                            },
                            children: b("Action.AcceptAll")
                        })]
                    })]
                })]
            }), i ? (0, t.jsx)(p, {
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
            p = c?.ShouldDisplayCookieBannerV3 && c.EssentialCookieList.length > 0,
            g = !o && !d && !p;
        return (0, a.useEffect)(() => {
            g && null != c && (0, s.setUserConsent)(c.NonEssentialCookieList, c.NonEssentialCookieList)
        }, [g, c]), o || !p || u ? null : (0, t.jsx)(h, {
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
        p = {
            XSmall: "gap-x-xsmall",
            Small: "gap-x-small",
            Medium: "gap-x-small",
            Large: "gap-x-small"
        },
        g = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        },
        h = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        b = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        f = {
            XSmall: ["text-body-small", "placeholder:text-body-small"],
            Small: ["text-body-small", "placeholder:text-body-small"],
            Medium: ["text-body-medium", "placeholder:text-body-medium"],
            Large: ["text-body-large", "placeholder:text-body-large"]
        },
        A = (0, a.forwardRef)((e, t) => {
            let {
                label: n,
                labelTooltip: r,
                leadingIconName: i,
                trailingIconName: A,
                leadingIconNode: I,
                trailingIconNode: v,
                hasError: y,
                error: E,
                helperText: C,
                size: N,
                variant: w = "Standard",
                isRequired: S,
                isDisabled: x,
                className: V,
                style: Z,
                inputContainerClassName: R,
                inputContainerClassStyle: T,
                id: L,
                ...P
            } = e, F = (0, o.default)(), X = L || F, B = `${X}-description`, k = N ?? "Large", G = y || !!E, _ = E || C, D = (0, a.useMemo)(() => i ? a.default.createElement(s.Icon, {
                name: i,
                size: k,
                className: "content-emphasis",
                "data-testid": "text-input-leading-icon"
            }) : I, [i, I, k]), W = (0, a.useMemo)(() => A ? a.default.createElement(s.Icon, {
                name: A,
                size: k,
                className: "content-emphasis",
                "data-testid": "text-input-trailing-icon"
            }) : v, [k, A, v]), U = n ? a.default.createElement("label", {
                htmlFor: X,
                className: (0, u.default)(b[k], "content-emphasis")
            }, n, S && a.default.createElement(a.default.Fragment, null, " ", a.default.createElement("span", {
                className: "content-default"
            }, "*"))) : null;
            return a.default.createElement("div", {
                "data-testid": "text-input-wrapper",
                className: (0, u.default)(`flex width-full flex-col gap-small ${V}`, {
                    [l.disabledOpacity]: x
                }),
                style: Z
            }, U && (r ? a.default.createElement("div", {
                className: "flex items-center gap-xsmall"
            }, U, a.default.createElement(c.LabelTooltip, r)) : U), a.default.createElement("div", {
                "data-testid": "text-input-container",
                className: (0, u.default)("foundation-web-input flex items-center width-full", d.INPUT_STROKE_BY_VARIANT[w], d.INPUT_BACKGROUND_BY_VARIANT[w], R, g[k], h[k], m[k], p[k], G ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                style: T
            }, D, a.default.createElement("input", {
                type: "text",
                id: X,
                ref: t,
                className: (0, u.default)("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", f[k]),
                style: {
                    appearance: "none"
                },
                "aria-invalid": G,
                "aria-describedby": _ ? B : void 0,
                required: S,
                ...P,
                disabled: x
            }), W), _ && a.default.createElement("span", {
                id: B,
                className: (0, u.default)("text-caption-small", {
                    "content-system-alert": G,
                    "content-default": !G
                })
            }, _))
        });
    A.displayName = "TextInput";
    let I = "configurewebapps:overrideschanged",
        v = e => {
            let {
                fields: l
            } = e, s = (0, a.useCallback)(() => l.map(e => e.read()), [l]), [o, c] = (0, a.useState)(s), [d, u] = (0, a.useState)(o), [m, p] = (0, a.useState)(!1), g = o.some(e => "" !== e), h = (0, a.useRef)(o);
            h.current = o;
            let b = (0, a.useCallback)(() => {
                let e = s(),
                    t = h.current;
                e.every((e, a) => e === t[a]) || (u(a => a.map((a, n) => a === t[n] ? e[n] ?? "" : a)), c(e), p(!0))
            }, [s]);
            (0, a.useEffect)(() => (window.addEventListener(I, b), () => {
                window.removeEventListener(I, b)
            }), [b]);
            let f = (e, t) => {
                    let a = l[e];
                    if (null == a) return;
                    a.write(t), p(!0);
                    let n = a.read(),
                        r = t => t.map((t, a) => a === e ? n : t);
                    c(r), u(r)
                },
                v = l.map((e, t) => m || !o[t] ? null : e.warning?.(o[t]) ?? null),
                y = l.map((e, t) => o[t] ? `${e.summaryLabel}: ${o[t]}${v[t]?" (not served)":""}` : "").filter(Boolean).join(" · ");
            return (0, t.jsx)("div", {
                className: "env-overrides-overlay flex bg-surface-100 radius-medium",
                children: (0, t.jsxs)(i.Popover, {
                    onOpenChange: e => {
                        e && b()
                    },
                    children: [(0, t.jsx)(i.PopoverTrigger, {
                        asChild: !0,
                        children: (0, t.jsx)(n.Button, {
                            size: "Small",
                            variant: g ? "Alert" : "Standard",
                            icon: g ? "icon-filled-triangle-exclamation" : "icon-regular-gear",
                            children: g ? y : "env"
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
                            children: [(0, t.jsx)(A, {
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
                            }), v[a] && (0, t.jsx)("span", {
                                role: "alert",
                                className: "text-caption-medium content-system-alert",
                                children: v[a]
                            }), (0, t.jsxs)("div", {
                                className: "flex gap-small",
                                children: [(0, t.jsx)(n.Button, {
                                    size: "Small",
                                    variant: "Emphasis",
                                    onClick: () => {
                                        f(a, d[a] ?? "")
                                    },
                                    children: "Set"
                                }), (0, t.jsx)(n.Button, {
                                    size: "Small",
                                    variant: "Standard",
                                    onClick: () => {
                                        f(a, "")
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
        E = e.i(586588),
        C = e.i(940311);
    let N = "mrrouter-env",
        w = /^(\d+)-/,
        S = /@(\d+)-/,
        x = {
            label: "MrRouter env",
            summaryLabel: "env",
            placeholder: "e.g. 19563-website-ne",
            emptyText: "default routing",
            read: C.getMrRouterEnvName,
            write: e => {
                (0, C.setMrRouterEnvName)(e), window.dispatchEvent(new Event(I))
            },
            warning: e => {
                let t = w.exec(e)?.[1],
                    a = y.document?.getElementById("rbx-sentry-config")?.dataset.release;
                return null == t || null == a || "" === a || S.exec(a)?.[1] === t ? null : `This page came from ${a}, not ${e}. The env may be missing, expired, or still deploying.`
            }
        },
        V = [x];
    e.s(["default", 0, function() {
        let [e, n] = (0, a.useState)(!1);
        return (0, a.useEffect)(() => {
            var e;
            let t, a, r;
            (null == (r = null == y.window ? null : (e = y.window.location.href, t = E.AnyUrl.parse(e).getOrNull(), a = t?.searchParams.get(N), null == t || null == a ? null : ((0, C.setMrRouterEnvName)(a.trim()), t.withSearchParams(t.searchParams.copyAndDelete(N)).toString()))) || (y.window?.location.replace(r), 0)) && (window.MrRouter = {
                getEnvName: C.getMrRouterEnvName,
                setEnvName: e => {
                    x.write(e ?? "")
                }
            }, n(!("Cypress" in window)))
        }, []), e ? (0, t.jsx)(v, {
            fields: V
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
    var p = e.i(233971);
    e.s(["default", 0, function(e) {
        let {
            userId: n
        } = e, {
            data: r
        } = (0, a.useQuery)({
            queryKey: ["isYourPrivacyChoicesModalEnabled"],
            queryFn: () => (0, p.getIsYourPrivacyChoicesModalEnabled)().getOrThrow(),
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
    var n, r, i, l, s, o, c, d, u, m, p, g, h, b, f, A, I, v, y, E = e.i(809804),
        C = e.i(865581),
        N = e.i(371847),
        w = e.i(285586),
        S = e.i(708923);
    e.i(350223);
    var x = e.i(874296),
        V = e.i(646424),
        Z = e.i(552566),
        R = e.i(587541),
        T = e.i(116163),
        L = e.i(519003),
        P = e.i(380952),
        F = e.i(217827),
        X = e.i(360702),
        B = e.i(645020),
        k = e.i(932598),
        G = e.i(982249),
        _ = e.i(332210),
        D = e.i(491965),
        W = e.i(887524),
        U = e.i(431545);
    let j = (e, t) => ["trustedFriendAction", e, t?.join(",") ?? void 0],
        Y = "RemoveTrustedConnection",
        J = "AddTrustedConnectionViaLink",
        z = "AddTrustedFriendDoubleOptin",
        M = "AddTrustedFriendWithVpc",
        O = "AcceptTrustedFriendViaLinkWithVpcRecipient",
        H = "AcceptTrustedFriendWithVpcRecipient",
        Q = "AcceptTrustedFriendViaLink",
        $ = "AcceptTrustedFriend",
        K = "PendingTrustedConnection",
        q = "PendingIncomingTrustedConnection",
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
            [Y]: en,
            [J]: er,
            [z]: et,
            [M]: et,
            [K]: et,
            [O]: ea,
            [H]: ea,
            [Q]: ea,
            [$]: ea,
            [q]: ea
        },
        el = "trustedFriendsOk",
        es = "sendTrustedFriendRequest",
        eo = "acceptTrustedFriend",
        ec = "acceptTrustedFriendViaLink",
        ed = "vpcUpsell",
        eu = "vpcLinkRecipientUpsell",
        em = "noop",
        ep = "addViaLinkEmpty",
        eg = {
            [Y]: {
                primary: {
                    textKey: "Action.OK"
                },
                handler: el
            },
            [J]: {
                primary: {
                    textKey: "Button.AddViaLink"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: ep
            },
            [z]: {
                primary: {
                    textKey: "Action.Add"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: es
            },
            [M]: {
                primary: {
                    textKey: "Action.Add",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: ed
            },
            [H]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: ed
            },
            [Q]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: ec
            },
            [$]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: eo
            },
            [O]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: eu
            },
            [K]: {
                primary: {
                    textKey: "Action.Add",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: em
            },
            [q]: {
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
        eh = {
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
    var eb = e.i(391855);
    let ef = (0, N.createContext)(null),
        eA = () => {
            let e = (0, N.useContext)(ef);
            if (null == e) throw Error("TrustedFriendsModal needs a TrustedFriendsModalHostContext provider");
            return e
        };
    var eI = e.i(245837),
        ev = e.i(10224);
    let ey = () => `${eI.default.friendsApi}/v1`,
        eE = () => ({
            retryable: !0,
            withCredentials: !0
        });
    async function eC(e) {
        let t = {
                url: `${ey()}/users/${e}/accept-trusted-friend-request`,
                ...eE()
            },
            {
                data: a
            } = await ev.post(t, {});
        return a
    }
    async function eN(e, t) {
        let a = t ? `?source=${encodeURIComponent(t)}` : "",
            n = {
                url: `${ey()}/users/${e}/send-trusted-friend-request${a}`,
                ...eE()
            },
            {
                data: r
            } = await ev.post(n, {});
        return r
    }
    async function ew(e, t) {
        let a = {
                url: `${ey()}/users/${e}/validate-trusted-friend-link`,
                ...eE()
            },
            {
                data: n
            } = await ev.post(a, {
                Tokens: t
            });
        return n
    }
    async function eS(e, t) {
        let a = {
                url: `${ey()}/users/${e}/add-trusted-friend-from-link`,
                ...eE()
            },
            {
                data: n
            } = await ev.post(a, {
                Tokens: t
            });
        return n
    }
    async function ex(e) {
        let t = {
                url: `${ey()}/users/${e}/create-trusted-friend-link`,
                ...eE()
            },
            {
                data: a
            } = await ev.post(t, {});
        return a
    }
    async function eV(e, t) {
        let a = t?.friendRequestToken && Array.isArray(t.friendRequestToken) ? t.friendRequestToken.join(",") : void 0,
            n = {
                url: `${eI.default.apiGatewayUrl}/profile-platform-api/v1/profiles/get`,
                ...eE()
            },
            {
                data: r
            } = await ev.post(n, {
                profileType: "User",
                profileId: e,
                components: [{
                    component: "TrustedFriendActions",
                    context: a
                }]
            });
        return r.components?.TrustedFriendActions?.action
    }
    async function eZ(e) {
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
    async function eR(e, t) {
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
    var eT = ((n = {})[n.Invalid = 0] = "Invalid", n[n.PlayerSearch = 1] = "PlayerSearch", n[n.InGame = 2] = "InGame", n[n.UserProfile = 3] = "UserProfile", n[n.QqContactImporter = 4] = "QqContactImporter", n[n.WeChatContactImporter = 5] = "WeChatContactImporter", n[n.QrCode = 6] = "QrCode", n[n.ProfileShare = 7] = "ProfileShare", n[n.PhoneContactImporter = 8] = "PhoneContactImporter", n[n.OffNetworkFriendLink = 9] = "OffNetworkFriendLink", n[n.FriendRecommendations = 10] = "FriendRecommendations", n),
        eL = e.i(735697);
    let eP = {
            [eT.QrCode]: {
                iconName: "icon-filled-squares-grid-qr",
                translationKey: ee.friendRequestOriginQrCode
            },
            [eT.PhoneContactImporter]: {
                iconName: "icon-filled-smartphone-portrait",
                translationKey: ee.friendRequestOriginPhoneContactImporter
            },
            [eT.PlayerSearch]: {
                iconName: "icon-filled-magnifying-glass",
                translationKey: ee.friendRequestOriginPlayerSearch
            }
        },
        eF = {
            mutualFriendCount: 0
        };

    function eX(e) {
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
            } = (0, U.useTranslation)(), {
                AvatarHeadshot: n,
                useUserNames: r
            } = eA(), {
                data: i,
                isSuccess: l,
                isFetching: s
            } = (0, S.useQuery)({
                queryKey: ["multiProfileInsights", t],
                queryFn: () => (0, eL.fetchMultiProfileInsights)(t),
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [o, c] = (0, N.useState)(eF);
            (0, N.useEffect)(() => {
                if (!l) return void c(eF);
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
                            o = eX(s?.friendsSinceDateTime);
                        o && (t = o);
                        let c = l.accountCreationDateInsight,
                            d = eX(c?.accountCreatedDateTime);
                        d && (a = new Date(1e3 * d).getFullYear());
                        let u = l.friendRequestOriginInsight;
                        u?.friendRequestOriginSource && (r = eP[u.friendRequestOriginSource])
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
                userAgeVerifiedBracketCatalogKey: p,
                friendRequestOriginDisplay: g
            } = o, h = r(t), b = (0, N.useMemo)(() => (function(e, t, a) {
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
            })(u, a, ee), [u, a]), f = p ?? "", A = f ? a(f) : "", I = A ? `${a(ee.ageGroupLabel)} ${A}` : "", v = (0, N.useMemo)(() => [{
                id: "age-group",
                iconName: "icon-filled-shield-check",
                label: I
            }, b ? {
                id: "friendship-duration",
                iconName: "icon-filled-calendar",
                label: b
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
            }, ...g ? [{
                id: "friend-request-origin",
                iconName: g.iconName,
                label: a(g.translationKey)
            }] : [], {
                id: "joined-year",
                iconName: "icon-filled-circle-i",
                label: a(ee.joinedInYear, {
                    year: m ?? ""
                })
            }].filter(e => {
                var t;
                return !!(t = e.label) && ("string" != typeof t || t.length > 0)
            }), [m, I, b, g, d, a]);
            return (0, E.jsxs)("div", {
                className: "radius-large bg-shift-100 padding-large flex flex-col gap-large",
                children: [(0, E.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [(0, E.jsxs)("div", {
                        className: "trusted-friend-social-avatar-circle bg-shift-200",
                        children: [(0, E.jsx)(n, {
                            userId: t,
                            className: "trusted-friend-social-avatar-thumb radius-circle"
                        }), (0, E.jsx)("div", {
                            className: "trusted-friend-social-avatar-loading-overlay",
                            "aria-hidden": !0
                        })]
                    }), (0, E.jsxs)("div", {
                        className: "flex flex-col gap-xxsmall min-width-0",
                        children: [(0, E.jsx)("p", {
                            className: "text-heading-small text-overflow-ellipsis margin-none",
                            children: h?.combinedName ?? ""
                        }), (0, E.jsx)("p", {
                            className: "text-body-medium content-default text-overflow-ellipsis margin-none",
                            children: h?.username ?? ""
                        })]
                    })]
                }), v.length && !s ? (0, E.jsx)("ul", {
                    className: "flex flex-row flex-wrap gap-medium justify-start items-center list-none margin-none padding-none",
                    children: v.map(e => {
                        let {
                            id: t,
                            iconName: a,
                            label: n
                        } = e;
                        return (0, E.jsxs)("li", {
                            className: "inline-flex max-width-full flex-row items-center gap-xsmall",
                            children: [(0, E.jsx)(D.Icon, {
                                name: a,
                                size: "XSmall",
                                className: "content-default shrink-0"
                            }), (0, E.jsx)("span", {
                                className: "text-body-medium content-default min-width-0",
                                children: n
                            })]
                        }, t)
                    })
                }) : null]
            })
        },
        ek = e => {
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
            } = (0, U.useTranslation)(), {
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
                } = (0, U.useTranslation)(), o = (0, eb.useQueryClient)(), {
                    startAccessManagementUpsell: c,
                    useUserNames: d
                } = eA(), u = d(t), m = (0, N.useMemo)(() => (function(e) {
                    if (!e || !(e in ei)) return;
                    let t = eg[e];
                    return {
                        primary: t.primary,
                        secondary: t.secondary,
                        handler: t.handler
                    }
                })(n), [n]), p = (0, N.useCallback)(async () => {
                    if (!m) return;
                    let {
                        handler: e
                    } = m, n = u?.username ?? "", d = async () => {
                        await o.invalidateQueries({
                            queryKey: ["trustedFriendStatus", t]
                        }), await o.invalidateQueries({
                            queryKey: j(t, a)
                        })
                    }, p = async () => {
                        if (!a?.length) throw Error("useGetTrustedFriendsModalButtons: linkTokens required for link accept flow");
                        await ew(t, a), await eS(t, a)
                    }, g = async () => {
                        await eZ(ex(t).then(e => {
                            let {
                                link: t
                            } = e;
                            return t
                        })), i(s(ee.trustedFriendLinkCopied)), await d(), await l?.(), r(!0)
                    }, h = async () => {
                        i(s(ee.trustedFriendRequestSent)), await d(), await l?.(), r(!0)
                    }, b = async () => {
                        i(s(ee.acceptedTrustedFriend, {
                            username: n
                        })), await d(), await l?.(), r(!0)
                    }, f = async e => {
                        switch (e) {
                            case el:
                                await l?.(), r(!0);
                                break;
                            case es:
                                await eN(t), await h();
                                break;
                            case eo:
                                await eC(t), await b();
                                break;
                            case ec:
                                await p(), await b();
                                break;
                            case ed:
                                r(!1), await eR(c, t), await l?.();
                                break;
                            case eu:
                                r(!1), await p(), await eR(c, t), await l?.();
                                break;
                            case ep:
                                await g()
                        }
                    };
                    try {
                        i(null), await f(e)
                    } catch {
                        i(s(ee.genericError))
                    }
                }, [t, a, s, r, u, i, o, l, m, c]);
                return {
                    buttonConfig: m,
                    performPrimaryAction: p
                }
            }({
                userId: n,
                linkTokens: r,
                trustedFriendAction: s,
                onClose: a,
                setToastMessage: o,
                onComplete: i
            }), m = (0, N.useCallback)(e => {
                e || a(!1)
            }, [a]), p = (0, N.useMemo)(() => eh[l], [l]), g = (0, N.useCallback)(() => {
                d?.primary.isDisabled || u().catch(() => void 0)
            }, [d, u]);
            return (0, E.jsx)(_.Dialog, {
                open: t,
                onOpenChange: m,
                size: "Medium",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: "Close",
                children: (0, E.jsxs)(_.DialogContent, {
                    children: [(0, E.jsxs)(_.DialogBody, {
                        className: "flex flex-col gap-medium",
                        children: [(0, E.jsx)(_.DialogTitle, {
                            className: "text-heading-small margin-none",
                            children: c(p.title)
                        }), (0, E.jsxs)("div", {
                            className: "text-body-medium content-default flex flex-col gap-xsmall",
                            children: [c(p.description), (0, E.jsx)("a", {
                                href: "https://help.roblox.com/hc/articles/37725513985812",
                                target: "_blank",
                                rel: "noreferrer",
                                className: "trusted-friends-modal-learn-more-link text-body-medium content-default",
                                children: c(ee.learnMore)
                            })]
                        }), (0, E.jsx)(eB, {
                            userId: n
                        })]
                    }), (0, E.jsx)(_.DialogFooter, {
                        className: "flex flex-col gap-small",
                        children: (0, E.jsxs)("div", {
                            className: "flex width-full min-width-0 flex-row gap-small items-center",
                            children: [(0, E.jsx)(G.Button, {
                                variant: "Emphasis",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                isDisabled: d?.primary.isDisabled === !0,
                                onClick: g,
                                children: (0, E.jsxs)("span", {
                                    className: "flex width-full min-width-0 flex-row items-center justify-center gap-small",
                                    children: [d?.primary.showVpcIcon ? (0, E.jsx)(D.Icon, {
                                        name: "icon-regular-lock-closed",
                                        size: "Medium",
                                        className: "flex shrink-0 items-center justify-center",
                                        "aria-hidden": !0
                                    }) : null, (0, E.jsx)("span", {
                                        className: "min-width-0",
                                        children: c(d?.primary.textKey ?? "")
                                    })]
                                })
                            }), d?.secondary ? (0, E.jsx)(G.Button, {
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
        eG = e => {
            let {
                open: t,
                onClose: a,
                userId: n,
                linkTokens: r,
                onComplete: i
            } = e, {
                translate: l
            } = (0, U.useTranslation)(), {
                startAccessManagementUpsell: s
            } = eA(), {
                data: o,
                isFetched: c,
                refetch: d
            } = (0, S.useQuery)({
                queryKey: j(n, r),
                queryFn: () => eV(n, {
                    friendRequestToken: r
                }),
                enabled: t,
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [u, m] = (0, N.useState)(null), p = (0, N.useCallback)(() => {
                m(null)
            }, []), g = (0, N.useMemo)(() => t && c ? o && o in ei ? ei[o] : "invalid" : "pending", [t, c, o]), h = (0, N.useCallback)(async () => {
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
            (0, N.useEffect)(() => {
                if ("pending" !== g) {
                    if ("UnlockTrustedFriendByFAE" === o) return void h().catch(() => void 0);
                    "invalid" === g && (m(l(ee.genericError)), a(!1))
                }
            }, [g, o, l, a, h]);
            let b = !(!t || "pending" === g || "invalid" === g);
            return (0, E.jsxs)(N.default.Fragment, {
                children: [u ? (0, E.jsx)(W.Snackbar, {
                    title: u,
                    onClose: p,
                    shouldAutoDismiss: !0
                }) : null, b && (0, E.jsx)(ek, {
                    open: t,
                    onClose: a,
                    userId: n,
                    linkTokens: r,
                    onComplete: i,
                    modalVariant: g,
                    trustedFriendAction: o,
                    setToastMessage: m
                })]
            })
        };
    var e_ = e.i(266712),
        eD = e.i(44170),
        eW = e.i(145420),
        eU = e.i(175067),
        ej = e.i(460987),
        eY = e.i(100266),
        eJ = e.i(723941),
        ez = e.i(476752),
        eM = e.i(851460),
        eO = ((r = {}).GameDetails = "game_details", r.Profile = "profile", r.Home = "home", r.Games = "games", r.Avatar = "avatar", r.Catalog = "catalog", r.Friends = "friends", r.ItemDetails = "item_details", r.Navigation = "navigation", r.PlaceId = "placeId", r.UserId = "userId", r.ShareLinks = "share_links", r.Chat = "chat", r.GiftCards = "gift_cards", r.NotificationSettings = "notification_settings", r.AccountInfo = "account_info", r.PrivacySettings = "privacy_settings", r.AppPermissionsSettings = "app_permissions_settings", r.ScreentimeSubsettings = "screentime_subsettings", r.BlockedExperiencesSubsettings = "blocked_experiences_subsettings", r.BlockedUsersSubsettings = "blocked_users_subsettings", r.ExperienceChatSubsettings = "experience_chat_subsettings", r.PartySubsettings = "party_subsettings", r.VoiceSubsettings = "voice_subsettings", r.CommunicationSettings = "communication_settings", r.CommunicationSubsettings = "communication_subsettings", r.TradingInventorySubsettings = "trading_inventory_subsettings", r.PrivateServerSubsettings = "private_server_subsettings", r.FriendsContactsSubsettings = "friends_contacts_subsettings", r.VisibilitySubsettings = "visibility_subsettings", r.ParentalControls = "parental_controls", r.SpendingSettings = "spending_settings", r.RobuxSettings = "robux_settings", r.Group = "group", r.ExternalWebUrl = "external_web_link", r.SecurityAlert = "security_alert", r.Fae = "fae", r.Messages = "messages", r.BuyRobux = "buy_robux", r.CurrencyTransfer = "currency_transfer", r.ProfileCard = "profile_card", r.AmpWizard = "amp_wizard", r.SupportCenter = "support_center", r.PlusUpsell = "plus_upsell", r.PlusReferralDashboard = "plus_referral_dashboard", r.PlusOnboarding = "plus_onboarding", r.PlusSubscribe = "plus_subscribe", r.PlusWebview = "plus_webview", r.AcceptGift = "accept_gift", r.Moments = "moments", r.Campaign = "campaign", r);
    (i = {}).Asset = "Asset", i.Bundle = "Bundle", i.Look = "Look";
    let eH = {
            Asset: "/catalog",
            Bundle: "/bundles",
            Look: "/looks"
        },
        eQ = {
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
        e$ = {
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
            Plus: "/plus"
        },
        eK = (e, t, a) => ({
            type: "linkResolved",
            context: "deepLink",
            params: {
                linkType: a,
                linkStatus: e,
                linkId: t
            }
        }),
        eq = "DeeplinkParserExperienceDetailsResolutionFailed",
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
    var e2 = ((l = e2 || {}).PROFILE_SHARE = "ProfileShare", l.QR_CODE = "QrCode", l),
        e1 = ((s = e1 || {}).AVATAR_ITEM_DETAILS = "AvatarItemDetails", s.AVATAR_ITEM_AFFILIATE = "AvatarItemAffiliate", s.CONTENT_POST = "ContentPost", s.EXPERIENCE_INVITE = "ExperienceInvite", s.EXPERIENCE_AFFILIATE = "ExperienceAffiliate", s.FRIEND_INVITE = "FriendInvite", s.NOTIFICATION_EXPERIENCE_INVITE = "NotificationExperienceInvite", s.PROFILE = "Profile", s.SCREENSHOT_INVITE = "ScreenshotInvite", s.SERVER = "Server", s.EXPERIENCE_DETAILS = "ExperienceDetails", s.EXPERIENCE_EVENT = "ExperienceEvent", s),
        e5 = ((o = e5 || {}).EXPERIENCE_V2 = "ExperienceV2", o.USER_TRUSTED_CONNECTION = "UserTrustedConnection", o.STUDIO_TRUSTED_CONNECTION = "StudioTrustedConnection", o.MOMENTS = "Moments", o.SCHOOL_INVITE = "SchoolInvite", o.REFERRAL = "Referral", o),
        e3 = ((c = e3 || {}).VALID = "Valid", c.EXPIRED = "Expired", c.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", c),
        e9 = ((d = e9 || {}).VALID = "Valid", d.EXPIRED = "Expired", d.CONSUMED = "Consumed", d.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", d.INVALID = "Invalid", d),
        e8 = ((u = e8 || {}).VALID = "Valid", u.SENDER_BLOCKED_RECIPIENT = "SenderBlockedRecipient", u.INVALID = "Invalid", u),
        e4 = ((m = e4 || {}).VALID = "Valid", m.EXPIRED = "Expired", m.INVITER_NOT_IN_EXPERIENCE = "InviterNotInExperience", m),
        e7 = ((p = e7 || {}).INVALID = "Invalid", p.VALID = "Valid", p.EXPIRED = "Expired", p),
        e6 = ((g = e6 || {}).INVALID = "Invalid", g.EXPIRED = "Expired", g.VALID = "Valid", g),
        te = ((h = te || {}).Zendesk = "zendesk", h),
        tt = ((b = tt || {}).INVALID = "Invalid", b.EXPIRED = "Expired", b.VALID = "Valid", b),
        ta = ((f = ta || {}).INVALID = "Invalid", f.VALID = "Valid", f),
        tn = ((A = tn || {}).INVALID = "Invalid", A.EXPIRED = "Expired", A.VALID = "Valid", A),
        tr = ((I = tr || {}).INVALID = "Invalid", I.VALID = "Valid", I),
        ti = ((v = ti || {})[v.INVALID = 0] = "INVALID", v[v.PROFILE = 1] = "PROFILE", v[v.HOME = 2] = "HOME", v);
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
        tp = e.i(778579),
        tg = e.i(817396),
        th = e.i(82927),
        tb = e.i(126392);
    let tf = {
            subscribe: (e, t, a) => {
                let n, r = !0;
                return (0, F.getRealtimeClient)().then(i => {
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
            subscribeToConnectionEvents: (e, t, a, n) => (0, F.getRealtimeClient)().then(r => {
                if (null == r) return Promise.reject(Error("The realtime client did not load"));
                r.SubscribeToConnectionEvents(e, t, a, n)
            })
        },
        tA = {
            avatarHeadshot: "AvatarHeadShot",
            gameIcon: "GameIcon",
            groupIcon: "GroupIcon",
            assetThumbnail: "Asset",
            bundleThumbnail: "BundleThumbnail",
            gamePassIcon: "GamePass"
        },
        tI = ["names.combinedName", "names.username"],
        tv = {
            startAccessManagementUpsell: e => (0, e_.startAccessManagementUpsell)(e),
            AvatarHeadshot: e => {
                let {
                    userId: t,
                    className: a
                } = e;
                return (0, E.jsx)(T.Thumbnail2d, {
                    type: "AvatarHeadShot",
                    size: "48x48",
                    format: "webp",
                    targetId: t,
                    containerClassName: a,
                    includeProfileFrame: !0
                })
            },
            useUserNames: e => (0, eY.useUserProfiles)([e], tI).data[e]?.names ?? void 0
        },
        ty = (e, t) => V.postUntyped(R.Url.parse(e).getOrThrow(), t, {
            credentials: "include"
        }).getOrThrow().then(e => ({
            data: e
        })),
        tE = (e, t) => V.get(R.Url.parse(`${eI.default.gamesApi}${e}`).getOrThrow(), t, {
            credentials: "include"
        }),
        tC = e => {
            let t = (0, eU.getGameLauncher)();
            return null != t && (t.joinMultiplayerGame((0, ej.withJoinAttemptId)({
                placeId: e,
                isPlayTogetherGame: !1
            })), !0)
        },
        {
            navigateToDeepLink: tN
        } = (y = {
            getDeviceMeta: () => (0, tm.getDeviceMeta)(),
            get navigateToHybridFeature() {
                let e = window.Roblox?.Hybrid?.Navigation;
                return e ? t => {
                    e.navigateToFeature(t, () => !0)
                } : void 0
            },
            sendEvent: (e, t, a) => {
                (0, tp.sendEventWithTarget)(e, t, a)
            },
            fireCounter: e => {
                (0, eW.fireEvent)(e)
            },
            resolveShareLinks: (e, t) => ty(`${eI.default.shareLinksApi}/v1/resolve-link`, {
                linkId: e,
                linkType: t
            }),
            resolveShareLinksV2: e => ty(`${eI.default.shareLinksApiV2}/v2/resolve`, {
                linkId: e
            }),
            getPlaceIdFromUniverseId: e => tE(`/v1/games?universeIds[]=${e}`, x.object({
                data: x.array(x.object({
                    rootPlaceId: x.optional(x.number())
                }))
            })).andThen(t => {
                let {
                    data: a
                } = t, n = a[0]?.rootPlaceId;
                return n ? (0, X.ok)(n) : (0, X.err)(Error(`Root place ID not found for universe ID: ${e}`))
            }).getOrThrow(),
            getUniverseIdFromPlaceId: e => tE(`/v1/games/multiget-place-details?placeIds=${String((0,B.parseInt)(e))}`, x.array(x.object({
                universeId: x.optional(x.number())
            }))).andThen(t => {
                let a = t[0]?.universeId;
                return a ? (0, X.ok)(a) : (0, X.err)(Error(`Universe ID not found for place ID: ${e}`))
            }).getOrThrow(),
            launchGame: function() {
                let e;
                for (var t = arguments.length, a = Array(t), n = 0; n < t; n++) a[n] = arguments[n];
                let [r, i] = a, l = (0, eU.getGameLauncher)();
                if (null == l) return;
                let s = (0, k.generateRandomUuid)(),
                    o = i.gamePlayIntentEventCtx,
                    c = {
                        ...i.properties,
                        joinAttemptId: s
                    },
                    {
                        rootPlaceId: d,
                        placeId: u,
                        gameInstanceId: m,
                        playerId: p,
                        joinData: g,
                        privateServerLinkCode: h,
                        referredByPlayerId: b
                    } = r;
                if (null == u) return;
                let f = (e, t) => {
                    (0, tp.sendEventWithTarget)(i.eventName, i.ctx, {
                        ...c,
                        ...e
                    }), (0, tp.sendGamePlayEvent)(o, t, void 0, s)
                };
                return u === d && m ? (f({
                    gameInstanceId: m
                }, d), e = l.joinGameInstance((0, ej.withJoinAttemptId)({
                    placeId: u,
                    gameId: m,
                    isPlayTogetherGame: !0,
                    referredByPlayerId: b
                }, s, o))) : d && p ? (f({
                    playerId: p
                }, d), e = l.followPlayerIntoGame((0, ej.withJoinAttemptId)({
                    userId: p
                }, s, o))) : h ? (f({}, u), e = l.joinPrivateGame((0, ej.withJoinAttemptId)({
                    placeId: u,
                    accessCode: null,
                    linkCode: h
                }, s, o))) : (f({}, u), e = l.joinMultiplayerGame((0, ej.withJoinAttemptId)({
                    placeId: u,
                    launchData: g?.launchData,
                    eventId: g?.eventId,
                    isPlayTogetherGame: !1,
                    referredByPlayerId: b
                }, s, o))), e
            },
            joinMultiplayerGame: tC,
            startGameWithDeepLinkUrl: (e, t) => {
                let a = (0, eU.getGameLauncher)();
                return null != a && (a.startGameWithDeepLinkUrl(e, t), !0)
            },
            startDeepLinkFlow: e => {
                let t = (0, eU.getGameLauncher)();
                return null != t && (t.startDeepLinkFlow(e), !0)
            },
            openStudio: e => {
                let {
                    placeId: t,
                    universeId: a,
                    startTeamTest: n,
                    instanceId: r,
                    annotationId: i
                } = e, l = (0, eU.getGameLauncher)();
                return !!t && !!a && null != l && (l.editGameInStudio({
                    placeId: t,
                    universeId: a,
                    startTeamTest: n,
                    instanceId: r,
                    annotationId: i
                }), !0)
            },
            startAccessManagementUpsell: e => (0, e_.startAccessManagementUpsell)(e),
            startChat: e => {
                (0, tm.getDeviceMeta)().isInApp ? window.location.href = `roblox://navigation/chat?userId=${e}&entryPoint=AppShellWebView` : document.dispatchEvent(new CustomEvent("Roblox.Chat.StartChat", {
                    detail: {
                        userId: (0, B.parseInt)(e)
                    }
                })), (0, tp.sendEventWithTarget)("startChatByUser", "click", {
                    userId: e
                })
            },
            getQueryParam: e => (0, th.getQueryParam)(e),
            getHelpDeskUrl: (e, t) => (0, tg.getHelpDeskUrl)(e, t)
        }, a = {
            [eO.Navigation]: e => ((e, t) => {
                let a, {
                        path: n,
                        params: r
                    } = t,
                    i = n[1];
                if (eQ[i])
                    for (let [e, t] of(a = eQ[i], Object.entries(r))) a = a.replace(`{${e}}`, t);
                else if (i === eO.ItemDetails.valueOf() && r.itemType && r.itemId) a = `${eH[r.itemType]}/${r.itemId}`;
                else if (i === eO.GameDetails && r.gameId) return e.getPlaceIdFromUniverseId(r.gameId).then(e => !!e && (window.location.href = `${e$.Games}/${e}`, !0)).catch(() => !1);
                else if (i === eO.Profile || i === eO.ProfileCard) r.userId ? a = `${e$.Users}/${r.userId}${e$.Profile}` : r.groupId && (a = `${e$.Groups}/${r.groupId}`);
                else if (i === eO.GiftCards) a = e$.GiftCards;
                else if (i === eO.ShareLinks) {
                    if ("v2" === r.v && void 0 !== r.code) {
                        let a = r.code || "";
                        return e.resolveShareLinksV2(r.code).then(async n => {
                            if ("Referral" === n.data.linkType) {
                                let t = n.data.status,
                                    r = eK(t, a, e5.REFERRAL);
                                e.sendEvent(r.type, r.context, r.params), "Valid" !== t && e.fireCounter("DeeplinkParserRobloxPlusReferralResolutionFailed");
                                let i = n.data.targetId ? `&referrerId=${n.data.targetId}` : "",
                                    l = "Valid" === t ? `referralCode=${a}${i}` : `referralStatus=${t}`;
                                return window.location.href = `${e$.Plus}?ctx=plus_referral&${l}`, !0
                            }
                            if ("Invalid" === n.data.status) return !1;
                            let i = eK(n.data.status, a, e5.EXPERIENCE_V2);
                            if (e.sendEvent(i.type, i.context, i.params), "Experience" === n.data.linkType && n.data.targetId) {
                                let t = n.data.customData || "{}";
                                await to(() => e.launchGame(tl(n.data.targetId, n.data.targetId, void 0, void 0, void 0, void 0, {
                                    launchData: t
                                }), e0(n.data.targetId, a, n.data.status))), window.location.href = `${e$.Games}/${n.data.targetId}`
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
                                let r = "UserTrustedConnection" === n.data.linkType ? e5.USER_TRUSTED_CONNECTION : e5.STUDIO_TRUSTED_CONNECTION,
                                    i = eK(n.data.status, a, r);
                                e.sendEvent(i.type, i.context, i.params), r === e5.USER_TRUSTED_CONNECTION && (window.location.href = t.url), window.location.href = `${e$.Users}/${n.data.targetId}${e$.Profile}?trustedFriendLinkCode=${a}`
                            } else if ("Moments" === n.data.linkType && n.data.targetId) {
                                let r = eK(n.data.status, a, e5.MOMENTS);
                                e.sendEvent(r.type, r.context, r.params), window.location.href = t.url
                            } else if ("SchoolInvite" === n.data.linkType) {
                                let r = eK(n.data.status, a, e5.SCHOOL_INVITE);
                                if (e.sendEvent(r.type, r.context, r.params), "Valid" !== n.data.status) return e.fireCounter("DeeplinkParserSchoolInviteResolutionFailed"), !1;
                                e.startDeepLinkFlow(t.url) || (window.location.href = t.url)
                            }
                            return !0
                        }).catch(() => !1)
                    }
                    switch (r.type) {
                        case e1.EXPERIENCE_INVITE:
                            if (null != r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e1.EXPERIENCE_INVITE).then(async a => {
                                    let n = a?.data?.experienceInviteData;
                                    if (n?.placeId == null) return !1;
                                    let i = eK(n.status, t, e1.EXPERIENCE_INVITE);
                                    return (e.sendEvent(i.type, i.context, i.params), n.status === e3.VALID && n.instanceId) ? (await to(() => e.launchGame(tl(n.placeId, n.placeId, n.instanceId, void 0, void 0, n.inviterId), e0(n.placeId.toString(), t, n.status))), window.location.href = `${e$.Games}/${n.placeId}`, !0) : (n.status === e3.EXPIRED || n.status === e3.INVITER_NOT_IN_EXPERIENCE) && (window.localStorage.setItem("ref_info", (0, ez.stringToBase64)(eJ.serialize({
                                        [n.placeId.toString()]: n.inviterId.toString()
                                    }).value)), window.location.href = `${e$.Games}/${n.placeId}?experienceInviteLinkId=${r.code}&experienceInviteStatus=${n.status}`, !0)
                                }).catch(() => (e.fireCounter("DeeplinkParserInviteResolutionFailed"), !1))
                            }
                            break;
                        case e1.NOTIFICATION_EXPERIENCE_INVITE:
                            if (r.code) return e.resolveShareLinks(r.code, e1.NOTIFICATION_EXPERIENCE_INVITE).then(t => {
                                let a = t?.data?.notificationExperienceInviteData;
                                if (a?.placeId) {
                                    let t = a.instanceId && a.status === e3.VALID,
                                        n = `${e$.ExperienceLauncher}placeId=${a.placeId}${a.launchData?`&launchData=${encodeURIComponent(encodeURIComponent(a.launchData))}`:""}${t?`&gameInstanceId=${a.instanceId}`:""}${a.inviterId?`&referredByPlayerId=${a.inviterId}`:""}`;
                                    return !1 !== e.startGameWithDeepLinkUrl(n, a.placeId)
                                }
                                return !1
                            }).catch(() => (e.fireCounter("DeeplinkParserNotificationInviteResolutionFailed"), !1));
                            break;
                        case e1.FRIEND_INVITE:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e1.FRIEND_INVITE).then(a => {
                                    let n = a?.data?.friendInviteData;
                                    if (n?.senderUserId == null) return !1;
                                    let r = eK(n.status, t, e1.FRIEND_INVITE);
                                    return e.sendEvent(r.type, r.context, r.params), (n.status === e9.VALID || n.status === e9.CONSUMED || n.status === e9.EXPIRED) && (window.location.href = `${e$.Users}/${n.senderUserId}${e$.Profile}`, !0)
                                }).catch(() => (e.fireCounter("DeeplinkParserFriendRequestResolutionFailed"), !1))
                            }
                            break;
                        case e1.PROFILE:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e1.PROFILE).then(a => {
                                    let n = a?.data?.profileLinkResolutionResponseData;
                                    if (n?.userId == null) return !1;
                                    let r = eK(n.status, t, e1.PROFILE);
                                    if (e.sendEvent(r.type, r.context, r.params), n.status === e8.VALID) {
                                        let t = (e => {
                                            switch (e?.toLowerCase()) {
                                                case e2.PROFILE_SHARE.toLowerCase():
                                                    return e2.PROFILE_SHARE;
                                                case e2.QR_CODE.toLowerCase():
                                                default:
                                                    return e2.QR_CODE
                                            }
                                        })(e.getQueryParam("source"));
                                        return window.location.href = `${e$.Users}/${n.userId}${e$.Profile}?friendshipSourceType=${t}`, !0
                                    }
                                    return !1
                                }).catch(() => (e.fireCounter("DeeplinkParserProfileShareResolutionFailed"), !1))
                            }
                            break;
                        case e1.SCREENSHOT_INVITE:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e1.SCREENSHOT_INVITE).then(a => {
                                    let n = a?.data?.screenshotInviteData;
                                    if (n?.placeId == null || ![e4.EXPIRED, e4.INVITER_NOT_IN_EXPERIENCE, e4.VALID].includes(n.status)) return !1;
                                    let i = eK(n.status, t, e1.SCREENSHOT_INVITE);
                                    if (e.sendEvent(i.type, i.context, i.params), n.status === e4.EXPIRED || n.status === e4.INVITER_NOT_IN_EXPERIENCE) return window.location.href = `${e$.Games}/${n.placeId}?experienceInviteLinkId=${r.code}&experienceInviteStatus=${n.status}`, !0;
                                    let l = `${e$.ExperienceLauncher}placeId=${n.placeId}`;
                                    return n.launchData && (l += `&launchData=${encodeURIComponent(encodeURIComponent(n.launchData))}`), n.instanceId && (l += `&gameInstanceId=${n.instanceId}`), !1 !== e.startGameWithDeepLinkUrl(l, n.placeId)
                                }).catch(() => (e.fireCounter("DeeplinkParserScreenshotInviteShareResolutionFailed"), !1))
                            }
                            break;
                        case e1.SERVER:
                            if (r.code) {
                                let {
                                    code: t
                                } = r;
                                return e.resolveShareLinks(r.code, e1.SERVER).then(a => {
                                    let n = a?.data?.privateServerInviteData;
                                    return n?.universeId != null && !![e7.VALID, e7.EXPIRED].includes(n.status) && (e.getPlaceIdFromUniverseId(n.universeId.toString()).then(a => {
                                        if (!a) return !1;
                                        let r = eK(n.status, t, e1.SERVER);
                                        return e.sendEvent(r.type, r.context, r.params), window.location.href = `${e$.Games}/${a}?privateServerLinkCode=${n.linkCode}`, !0
                                    }).catch(() => !1), !0)
                                }).catch(() => (e.fireCounter("DeeplinkParserPrivateServerLinkResolutionFailed"), !1))
                            }
                            break;
                        case e1.EXPERIENCE_AFFILIATE: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e1.EXPERIENCE_AFFILIATE).then(a => {
                                let n = a?.data?.experienceAffiliateData;
                                if (n?.status !== ta.VALID) return !1;
                                if (n?.universeId == null) {
                                    let a = eK(n.status, t, e1.EXPERIENCE_AFFILIATE);
                                    if (e.sendEvent(a.type, a.context, a.params), n.fallbackType === ti.PROFILE && n.fallbackId) window.location.href = `${e$.Users}/${n.fallbackId}${e$.Profile}`;
                                    else {
                                        let e = `${window.location.protocol}/${window.location.hostname}${window.location.pathname}?type=${e1.EXPERIENCE_AFFILIATE}&code=${r.code}`;
                                        window.location.href = `/?referralUrl=${encodeURIComponent(e)}`
                                    }
                                    return !0
                                }
                                return e.getPlaceIdFromUniverseId(n.universeId.toString()).then(a => {
                                    if (!a) return !1;
                                    let i = eK(n.status, t, e1.EXPERIENCE_AFFILIATE);
                                    e.sendEvent(i.type, i.context, i.params);
                                    let l = `${window.location.protocol}//${window.location.hostname}${window.location.pathname}?type=${e1.EXPERIENCE_AFFILIATE}&code=${r.code}`,
                                        s = `${e$.Games}/${a}?shareLinkSourceType=${e1.EXPERIENCE_AFFILIATE}&referralUrl=${encodeURIComponent(l)}`;
                                    return s = ts(s, n.joinData), window.location.href = s, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(eq), !1))
                        }
                        case e1.EXPERIENCE_DETAILS: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e1.EXPERIENCE_DETAILS).then(a => {
                                let n = a?.data?.experienceDetailsInviteData;
                                return n?.universeId != null && n.status === e6.VALID && e.getPlaceIdFromUniverseId(n.universeId.toString()).then(a => {
                                    if (!a) return !1;
                                    let r = eK(n.status, t, e1.EXPERIENCE_DETAILS);
                                    return e.sendEvent(r.type, r.context, r.params), window.location.href = `${e$.Games}/${a}?shareLinkSourceType=${e1.EXPERIENCE_DETAILS}`, !0
                                }).catch(() => !1)
                            }).catch(() => (e.fireCounter(eq), !1))
                        }
                        case e1.AVATAR_ITEM_DETAILS:
                        case e1.AVATAR_ITEM_AFFILIATE: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r, a = r.type === e1.AVATAR_ITEM_AFFILIATE ? e1.AVATAR_ITEM_AFFILIATE : e1.AVATAR_ITEM_DETAILS;
                            return e.resolveShareLinks(r.code, a).then(n => {
                                let i = n?.data?.avatarItemDetailsData;
                                if (i?.itemId == null || "" === i.itemId || "0" === i.itemId || !(i.itemType in e$) || i.status !== tt.VALID) return !1;
                                let l = i.itemType,
                                    s = eK(i.status, t, a);
                                return e.sendEvent(s.type, s.context, s.params), window.location.href = `${e$[l]}/${i.itemId}?pid=share&is_retargeting=false&deep_link_value=${r.code}`, !0
                            }).catch(() => (e.fireCounter(a === e1.AVATAR_ITEM_AFFILIATE ? "DeeplinkParserAvatarItemAffiliateResolutionFailed" : "DeeplinkParserAvatarItemDetailsResolutionFailed"), !1))
                        }
                        case e1.CONTENT_POST: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e1.CONTENT_POST).then(a => {
                                let n = a?.data?.contentPostData;
                                if (!n || n.status !== tn.VALID) return !1;
                                let r = eK(n.status, t, e1.CONTENT_POST);
                                return e.sendEvent(r.type, r.context, r.params), window.location.href = `${e$.AppLauncher}${e$.ContentPost}?userId=${n.postCreatorId}&postId=${n.postId}`, window.location.href = `${e$.Users}/${n.postCreatorId}${e$.Profile}`, !0
                            }).catch(() => (e.fireCounter("DeeplinkParserContentPostResolutionFailed"), !1))
                        }
                        case e1.EXPERIENCE_EVENT: {
                            if (!r.code) break;
                            let {
                                code: t
                            } = r;
                            return e.resolveShareLinks(r.code, e1.EXPERIENCE_EVENT).then(a => {
                                let n = a?.data?.experienceEventData;
                                if (n?.universeId == null || !n.placeId || n.status !== tr.VALID) return !1;
                                let r = eK(n.status, t, e1.EXPERIENCE_EVENT);
                                e.sendEvent(r.type, r.context, r.params);
                                let i = `${e$.ExperienceLauncher}placeId=${n.placeId}`;
                                return i = ts(i, n.joinData), !1 !== e.startGameWithDeepLinkUrl(i, n.placeId)
                            }).catch(() => (e.fireCounter("DeeplinkParserExperienceEventResolutionFailed"), !1))
                        }
                    }
                } else if (i === eO.Chat && r.userId) return e.startChat(r.userId), Promise.resolve(!0);
                else if (i === eO.ExternalWebUrl) {
                    let t;
                    if (r.domain === te.Zendesk) {
                        let {
                            articleId: a,
                            locale: n
                        } = r;
                        (t = e.getHelpDeskUrl(n, a)) && window.open(t, "_blank")
                    }
                    return Promise.resolve(!!t)
                } else if (i === eO.Avatar) a = Object.keys(r).length ? t.url : e$.Avatar;
                else if (i === eO.Group) r.groupId && (a = r.forumCategoryId && r.forumPostId && r.forumCommentId ? `${e$.Groups}/${r.groupId}#!/forums/category-${r.forumCategoryId}/post/post-${r.forumPostId}/comment/${r.forumCommentId}` : `${e$.Groups}/${r.groupId}`);
                else if (i === eO.SupportCenter) a = r.universeId && r.ticketId ? `${e$.SupportCenter}#!/tickets/${r.universeId}/${r.ticketId}` : e$.SupportCenter;
                else if (i === eO.SecurityAlert) a = r.payload && r.username ? `${e$.SecurityAlert}?payload=${r.payload}&username=${r.username}` : `${e$.SecurityAlert}?payload=null&username=`;
                else if (i === eO.Fae) {
                    let t = e.startAccessManagementUpsell({
                        featureName: "TriggerAgeVerifyRecourse",
                        namespace: "social/Upsells"
                    });
                    return t ? t.then(() => !0).catch(() => !1) : Promise.resolve(!1)
                } else if (i === eO.CurrencyTransfer) {
                    let n = r.transferrequestid ?? r.transferRequestId ?? r.transferrequestId,
                        i = (r.direction ?? r.Direction)?.toLowerCase(),
                        l = r.userid ?? r.userId,
                        s = r.transferorigination ?? r.transferOrigination;
                    if (n || "send" === i && l && s) {
                        let n = e.getDeviceMeta();
                        if (n?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        a = t.url
                    }
                } else if (i === eO.AcceptGift) {
                    if (r.giftId) {
                        let n = e.getDeviceMeta();
                        if (n?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                        a = t.url
                    }
                } else if (i === eO.Moments || i === eO.Campaign) {
                    let n = e.getDeviceMeta();
                    if (n?.isDesktop && e.startDeepLinkFlow(t.url)) return Promise.resolve(!0);
                    a = t.url
                } else if (i === eO.AmpWizard) a = t.url;
                else if (i === eO.PlusUpsell) a = t.url;
                else if (i === eO.PlusReferralDashboard) a = t.url;
                else if (i === eO.PlusOnboarding) a = t.url;
                else if (i === eO.PlusSubscribe) {
                    let e = eM.UrlSearchParams.new([..."PlusReferralLandingSheet" === r.surface ? [
                        ["ctx", "plus_referral"]
                    ] : [], ...r.referrer_id ? [
                        ["referrerId", r.referrer_id]
                    ] : []]).toString();
                    a = e ? `${e$.Plus}?${e}` : e$.Plus
                }
                return a ? window.location.href = a : e.fireCounter("DeeplinkParserNavigationFailed"), Promise.resolve(!!a)
            })(y, e),
            [eO.PlaceId]: e => ((e, t) => {
                let {
                    params: a
                } = t;
                if (!a.placeId) return Promise.resolve(!1);
                if (a.linkCode) return window.location.href = `${e$.Games}/${a.placeId}?privateServerLinkCode=${a.linkCode}`, Promise.resolve(!0);
                if (a.accessCode) return window.location.href = `${e$.GameStart}?placeId=${a.placeId}&accessCode=${a.accessCode}`, Promise.resolve(!0);
                if (a.launchData) {
                    let t = `${e$.ExperienceLauncher}placeId=${a.placeId}${a.launchData?`&launchData=${a.launchData}`:""}`,
                        n = Number(a.placeId);
                    return Promise.resolve(!1 !== e.startGameWithDeepLinkUrl(t, n))
                }
                return Promise.resolve(!1 !== e.joinMultiplayerGame((0, B.parseFloat)(a.placeId) ?? NaN))
            })(y, e),
            [eO.UserId]: e => {
                let {
                    userId: t
                } = e.params;
                return t && (window.location.href = `/games/start?userId=${t}`), Promise.resolve(!!t)
            },
            [eO.Group]: e => {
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
        tw = e => V.getUntyped((0, L.getPageBaseUrls)().apiGateway.withPath(`/guac-v2/v1/bundles/${e}`), {
            credentials: "include"
        }).getOrThrow(),
        tS = {
            Thumbnail: e => {
                let {
                    type: t,
                    targetId: a,
                    containerClass: n,
                    includeProfileFrame: r
                } = e;
                return (0, E.jsx)(T.Thumbnail2d, {
                    type: tA[t],
                    size: "150x150",
                    format: "webp",
                    targetId: a,
                    containerClassName: n,
                    includeProfileFrame: r
                })
            },
            getLocale: () => (0, P.getLocale)(),
            formatFullDate: e => {
                let t = (0, P.getLocale)(),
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
                return null == (0, eU.getGameLauncher)() ? null : tC
            },
            parseDeepLink: e => tu(e),
            navigateToDeepLink: e => tN(e),
            getReportAbuseConfig: () => tw("report-abuse-ui"),
            callGuacBehaviour: tw,
            getDeviceMeta: () => (0, tm.getDeviceMeta)(),
            getCurrentUserId: () => String((0, tb.getCurrentUser)()?.id ?? null ?? ""),
            hashStringWithSha256: e => (0, eD.hashStringWithSha256)(e),
            TrustedFriendsModal: e => {
                let {
                    userId: t,
                    linkTokens: a,
                    onClose: n
                } = e;
                return (0, E.jsx)(ef.Provider, {
                    value: tv,
                    children: (0, E.jsx)(eG, {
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
    var tx = e.i(981498),
        tV = e.i(423517),
        tZ = e.i(257771),
        tR = e.i(270784),
        tT = e.i(889375);
    let tL = "Website.Navigation",
        tP = x.looseObject({
            layers: x.record(x.string(), x.looseObject({
                experimentName: x.optional(x.string())
            }))
        }),
        tF = !1,
        tX = async () => {
            if (!tF) {
                tF = !0;
                try {
                    let e = await V.post((0, L.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                        layers: {
                            [tL]: {}
                        }
                    }, tP, {
                        credentials: "include"
                    }).getOrThrow();
                    if (!e.layers[tL]?.experimentName) return;
                    let t = (0, tb.getCurrentUser)()?.id;
                    (0, tT.sendEvent)(tV.EXPOSED_EVENT_NAME, tV.EXPERIMENTATION_TARGET_NAME, (0, tZ.buildLayerExposureEvent)(e, tL, null == t ? 0 : (0, tb.userIdToNumber)(t), (0, tR.getBrowserTrackerId)() || "0"))
                } catch {
                    tF = !1
                }
            }
        }, tB = "Website.DownloadFunnel", tk = x.looseObject({
            layers: x.record(x.string(), x.looseObject({
                experimentName: x.optional(x.string())
            }))
        }), tG = !1, t_ = async () => {
            if (tG) return;
            tG = !0;
            let e = await V.post((0, L.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [tB]: {}
                }
            }, tk, {
                credentials: "include"
            });
            if (e.isErr()) {
                tG = !1;
                return
            }
            if (!e.value.layers[tB]?.experimentName) return;
            let t = (0, tb.getCurrentUser)()?.id;
            (0, tT.sendEvent)(tV.EXPOSED_EVENT_NAME, tV.EXPERIMENTATION_TARGET_NAME, (0, tZ.buildLayerExposureEvent)(e.value, tB, null == t ? 0 : (0, tb.userIdToNumber)(t), (0, tR.getBrowserTrackerId)() || "0"))
        }, tD = "Website.TopSearchResultsPage.Exposure", tW = x.looseObject({
            layers: x.record(x.string(), x.looseObject({
                parameters: x.nullish(x.record(x.string(), x.unknown()))
            }))
        }), tU = !1, tj = async () => {
            if (tU) return;
            tU = !0;
            let e = await V.post((0, L.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [tD]: {}
                }
            }, tW, {
                credentials: "include"
            });
            if (e.isErr()) {
                tU = !1;
                return
            }
            let t = e.value.layers[tD]?.parameters;
            if (null == t || !("shouldShowTopResults" in t)) return;
            let a = (0, tb.getCurrentUser)()?.id;
            (0, tT.sendEvent)(tV.EXPOSED_EVENT_NAME, tV.EXPERIMENTATION_TARGET_NAME, (0, tZ.buildLayerExposureEvent)(e.value, tD, null == a ? 0 : (0, tb.userIdToNumber)(a), (0, tR.getBrowserTrackerId)() || "0"))
        }, tY = x.object({
            plusIdentityBadgeEnabled: x.optional(x.boolean())
        }), tJ = {
            queryKey: ["guac/web-plus-identity-badge"],
            queryFn: () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/web-plus-identity-badge"), tY, {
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
    var tz = e.i(115718);
    let tM = (0, C.default)(() => e.A(957562).then(e => ((0, tx.trackAppShellCounter)("NavLoad", {
            outcome: "loaded"
        }), e), e => {
            throw (0, tx.trackAppShellCounter)("NavLoad", {
                outcome: "failed"
            }), e
        }), {
            loadableGenerated: {
                modules: [379068]
            },
            loading: () => (0, E.jsx)("div", {
                className: "nav-header-offset",
                "aria-hidden": "true"
            })
        }),
        tO = x.object({
            isVNGComplianceEnabled: x.optional(x.boolean())
        }),
        tH = () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/intl-auth-compliance"), tO, {
            credentials: "include"
        }).getOrThrow(),
        tQ = x.object({
            notificationsCanAccessStream: x.optional(x.boolean())
        }),
        t$ = () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/navigation-header-ui"), tQ, {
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
        tK = x.object({
            count: x.number()
        }),
        tq = (e, t) => V.get(R.Url.parse(`https://${e}.${(0,L.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(t), tK, {
            credentials: "include"
        }).map(e => {
            let {
                count: t
            } = e;
            return t
        }).getOrThrow(),
        t0 = () => tq("friends", "/v1/user/friend-requests/count"),
        t2 = () => tq("privatemessages", "/v1/messages/unread/count"),
        t1 = () => tq("trades", "/v1/trades/inbound/count"),
        t5 = e => V.get(R.Url.parse(`https://economy.${(0,L.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}/currency`), x.object({
            robux: x.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        t3 = ["control", "hideCreditAndRobux", "showCreditAndRobux"],
        t9 = x.object({
            creditDisplayConfig: x.nullable(x.string()),
            creditBalance: x.nullable(x.number()),
            currencyCode: x.nullable(x.string())
        }),
        t8 = () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/credit-balance/v1/get-credit-balance-for-navigation"), t9, {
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
        t4 = () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/robuxbadge/v1/robuxbadge"), x.object({
            is_virtual_item_available: x.boolean(),
            active_virtual_item_start_time_seconds_utc: x.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        t7 = () => V.postUntyped((0, L.getPageBaseUrls)().authApi.withPath("/v2/logout"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(),
        t6 = "Accounts.AccountSwitcher",
        ae = "Website.LogoutUpsell",
        at = x.object({
            layers: x.object({
                [t6]: x.object({
                    parameters: x.object({
                        isAccountSwitcherEnabled: x.optional(x.unknown())
                    })
                })
            })
        }),
        aa = x.object({
            layers: x.object({
                [ae]: x.object({
                    parameters: x.object({
                        IsPromptsServiceEnabled: x.optional(x.unknown())
                    })
                })
            })
        }),
        an = () => t ??= V.post((0, L.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [t6]: {}
            }
        }, at, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[t6].parameters.isAccountSwitcherEnabled
        }).getOrDefault(!1),
        ar = () => V.post((0, L.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [ae]: {}
            }
        }, aa, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[ae].parameters.IsPromptsServiceEnabled
        }).getOrDefault(!1),
        ai = x.object({
            IsEmailUpsellAtLogoutEnabled: x.optional(x.boolean())
        }),
        al = x.object({
            emailAddress: x.optional(x.nullable(x.string()))
        }),
        as = async () => {
            let e = await V.get((0, L.getPageBaseUrls)().authApi.withPath("/v2/metadata"), ai, {
                credentials: "include"
            }).getOrNull();
            if (e?.IsEmailUpsellAtLogoutEnabled !== !0) return !1;
            let t = await V.get(R.Url.parse(`https://accountsettings.${(0,L.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath("/v1/email"), al, {
                credentials: "include"
            }).getOrNull();
            return null != t && !t.emailAddress
        }, ao = e => R.Url.parse(`https://notifications.${(0,L.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(e), ac = () => V.get(ao("/v2/stream-notifications/unread-count"), x.object({
            unreadNotifications: x.number()
        }), {
            credentials: "include"
        }).map(e => {
            let {
                unreadNotifications: t
            } = e;
            return t
        }).getOrThrow(), ad = () => V.postUntyped(ao("/v2/stream-notifications/clear-unread"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(), au = (e, t) => {
            let a, n = !0,
                r = () => {
                    t()
                };
            return (0, F.getRealtimeClient)().then(t => {
                n && null != t && (t.Subscribe(e, r), a = () => {
                    t.Unsubscribe(e, r)
                })
            }), () => {
                n = !1, a?.()
            }
        }, am = x.object({
            displayName: x.string(),
            hasVerifiedBadge: x.boolean()
        }), ap = e => (0, S.useQuery)({
            queryKey: ["navigation-user", e],
            queryFn: () => V.get(R.Url.parse(`https://users.${(0,L.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}`), am, {
                credentials: "include"
            }).getOrThrow(),
            enabled: null != e,
            staleTime: 1 / 0
        }).data, ag = e => ap(e.id)?.displayName ?? e.displayName ?? "", ah = e => ap(e.id)?.hasVerifiedBadge ?? e.hasVerifiedBadge, ab = x.object({
            access: x.string()
        }), af = x.object({
            eligibility: x.union([x.string(), x.number()])
        }), aA = new Map([
            ["Invalid", "Invalid"],
            ["Eligible", "Eligible"],
            ["Ineligible", "Ineligible"],
            [0, "Invalid"],
            [1, "Eligible"],
            [2, "Ineligible"]
        ]), aI = x.object({
            referrals: x.array(x.object({
                senderUserId: x.union([x.number(), x.string()])
            }))
        }), av = x.object({
            prefix: x.string(),
            algorithmName: x.string(),
            entries: x.array(x.object({
                type: x.union([x.literal(0), x.literal(1), x.literal(2)]),
                score: x.number(),
                universeId: x.number(),
                canonicalTitle: x.nullable(x.string()),
                thumbnailUrl: x.nullable(x.string()),
                searchQuery: x.string(),
                trendingSearchStartDateTime: x.nullable(x.string())
            }))
        }), ay = x.object({
            Args: x.object({
                Prefix: x.string(),
                Limit: x.number(),
                Algo: x.nullable(x.string())
            }),
            Data: x.array(x.object({
                Query: x.string(),
                Score: x.number()
            }))
        }), aE = new AbortController, aC = () => (aE.abort(), (aE = new AbortController).signal), aN = e => V.get((0, L.getPageBaseUrls)().apiGateway.withPath(`/games-autocomplete/v1/get-suggestion/${encodeURIComponent(e.toLowerCase())}`), av, {
            credentials: "include",
            signal: aC()
        }).getOrThrow(), aw = (e, t, a, n, r) => {
            var i;
            let l, s;
            return V.get((r ? (0, L.getPageBaseUrls)().apiGateway : (0, L.getPageBaseUrls)().apiGatewayCdn).withPath("/autocomplete-avatar/v2/suggest").withSearchParams({
                prefix: e.toLowerCase(),
                limit: String(a),
                lang: t,
                q: n
            }), ay, {
                credentials: "include",
                signal: (i = aC(), l = new AbortController, s = setTimeout(() => {
                    l.abort(new DOMException("The request timed out.", "TimeoutError"))
                }, 5e3), i.addEventListener("abort", () => {
                    clearTimeout(s), l.abort(i.reason)
                }, {
                    once: !0
                }), l.signal)
            }).getOrThrow()
        }, aS = e => e instanceof Z.AbortError && "Abort" === e.cause.code, ax = e => {
            let {
                universeId: t,
                onLoad: a
            } = e;
            return (0, E.jsx)(T.Thumbnail2d, {
                targetId: t,
                type: "GameIcon",
                size: "150x150",
                format: "jpeg",
                containerClassName: "thumbnail-icon",
                onLoad: a
            })
        }, aV = e => {
            let {
                userId: t,
                altName: a,
                containerClass: n
            } = e;
            return (0, E.jsx)(T.Thumbnail2d, {
                targetId: t,
                type: "AvatarHeadShot",
                altName: a,
                containerClassName: n,
                includeProfileFrame: !0
            })
        }, aZ = () => {
            let {
                data: e = !1
            } = (0, S.useQuery)(tJ);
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
        return (0, E.jsx)(tM, {
            user: t,
            location: a,
            serverHints: d,
            ageBadgeControl: r,
            showUncheckedBadge: i,
            getIntAuthCompliancePolicy: tH,
            getNavigationHeaderBehavior: t$,
            getFriendRequestCount: t0,
            getMessageUnreadCount: t2,
            logLeftNavExposure: tX,
            logTopNavDownloadExposure: t_,
            getTradeInboundCount: t1,
            getUserCurrency: t5,
            getCreditBalanceForNavigation: t8,
            getRobuxBadge: t4,
            isTopNavDownloadEnabled: () => o,
            getIsTopSearchResultsEnabled: () => c,
            logTopSearchResultsExposure: tj,
            logout: t7,
            getAccountSwitcherEnabled: an,
            getLogoutPromptsServiceEnabled: ar,
            shouldShowLegacyEmailUpsell: as,
            getNotificationUnreadCount: ac,
            clearNotificationUnread: ad,
            subscribeRealTime: au,
            AvatarHeadshot: aV,
            useLiveUserNameForDisplay: ag,
            useHasVerifiedBadge: ah,
            useStreamedValue: N.use,
            useIsPlusBadgeEnabled: aZ,
            isReferralRolloutEnabled: s,
            usePlusStatus: e => ((e, t, a, n) => {
                let r = e && !t,
                    {
                        data: i,
                        isPending: l
                    } = (0, S.useQuery)({
                        queryKey: ["plus-referrals", "viewer-subscription"],
                        enabled: r,
                        queryFn: () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/access-management/v1/upsell-feature-access").withSearchParams({
                            featureName: "IsRobloxPlusSubscribed",
                            namespace: "subscriptions/PlusSubscription"
                        }), ab, {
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
                    } = (0, S.useQuery)({
                        queryKey: ["plus-referrals", "sender-eligibility"],
                        enabled: a && s,
                        queryFn: async () => {
                            let e = await n;
                            return null != e ? aA.get(e) : V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/subscriptions/v2/referral-eligibility"), af, {
                                credentials: "include"
                            }).map(e => {
                                let {
                                    eligibility: t
                                } = e;
                                return aA.get(t)
                            }).getOrThrow()
                        },
                        staleTime: 1 / 0
                    }),
                    {
                        data: d
                    } = (0, S.useQuery)({
                        queryKey: ["plus-referrals", "pending-referrer"],
                        enabled: a && e && !o && !s,
                        queryFn: () => V.get((0, L.getPageBaseUrls)().apiGateway.withPath("/subscriptions/v2/referrals").withSearchParams({
                            Status: "1",
                            PageSize: "5"
                        }), aI, {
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
            getGamesAutocompleteSuggestions: aN,
            getAvatarAutocompleteSuggestions: aw,
            isSearchRequestCancelled: aS,
            getInternalPageName: () => l,
            getLocale: P.getLocale,
            GameIconThumbnail: ax,
            notificationStreamTransport: tf,
            notificationStreamHost: tS,
            captureNotificationStreamError: (e, t) => {
                (0, w.captureException)(e, t)
            },
            searchLanding: tz.searchLandingCapability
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
    let p = e => {
        let t, a = (t = i.window, t?.Roblox?.Hybrid?.Game),
            n = a?.launchGame;
        return null == n ? null : new Promise(t => {
            n.call(a, e, () => {
                t()
            })
        })
    };
    e.i(350223);
    var g = e.i(874296);
    e.i(723941), g.object({
        RobloxLocale: g.nullable(g.string()),
        GameLocale: g.nullable(g.string()),
        PlayerChannelName: g.nullable(g.string()),
        ChannelName: g.nullable(g.string()),
        StudioChannelName: g.nullable(g.string()),
        IsDuarAutoOptInEnabled: g.boolean(),
        IsDuarOptOutDisabled: g.boolean(),
        IsOmitPlayerChannelForWinAndMacEnabled: g.boolean()
    });
    let h = e => null == e || "LIVE" === e.toUpperCase() ? "" : e,
        b = (0, n.default)(() => e.A(593401), {
            loadableGenerated: {
                modules: [518661]
            },
            ssr: !1
        }),
        f = (0, n.default)(() => e.A(715216), {
            loadableGenerated: {
                modules: [142742]
            },
            ssr: !1
        }),
        A = (0, n.default)(() => e.A(932954), {
            loadableGenerated: {
                modules: [233080]
            },
            ssr: !1
        }),
        I = e => (0, d.getPageBaseUrls)().wwwRoblox.withPath(e).toString();
    e.s(["default", 0, function(e) {
        let {
            settings: n,
            userId: d,
            isWindowsOrMac: g,
            osName: v,
            isInApp: y
        } = e, [E, C] = (0, a.useState)(null), [N, w] = (0, a.useState)(!1), [S, x] = (0, a.useState)(!1), V = (0, a.useRef)(null), Z = (0, a.useRef)(null);
        (0, a.useEffect)(() => {
            let e = {
                    placeLauncherUrl: I("/Game/PlaceLauncher.ashx"),
                    robloxLocale: n.RobloxLocale ?? "",
                    gameLocale: n.GameLocale ?? "",
                    playerChannel: h(n.PlayerChannelName),
                    studioChannel: h(n.StudioChannelName),
                    isDuarAutoOptInEnabled: n.IsDuarAutoOptInEnabled,
                    isDuarOptOutDisabled: n.IsDuarOptOutDisabled,
                    isOmitPlayerChannelForWinAndMacEnabled: n.IsOmitPlayerChannelForWinAndMacEnabled
                },
                t = (0, s.createGameLauncher)({
                    getConfig: () => e,
                    getBrowserTrackerId: l.getBrowserTrackerId,
                    isAuthenticated: () => null != d,
                    getUserId: () => d,
                    isWindowsOrMac: () => g,
                    onEvent: (e, t) => {
                        "startClientAttempted" === e && (0, u.trackAppShellCounter)("GameLaunch", {
                            outcome: "attempted"
                        }), (0, m.logGameLaunchEvent)(v, e, t)
                    },
                    onLaunchStarted: (e, t) => {
                        C({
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
                        }), console.error(e), w(!0)
                    },
                    onGuestLaunch: () => {
                        x(!0)
                    },
                    ...y ? {
                        launchInApp: p
                    } : {}
                });
            return V.current = t, (0, c.setGameLauncher)(t), () => {
                V.current = null, (0, c.setGameLauncher)(null)
            }
        }, [n, d, g, v, y]);
        let R = async e => {
            null != e.placeId && i.window?.localStorage.removeItem("ref_info"), V.current?.beginInstall(e);
            let t = Z.current;
            if (null == t || null == i.window) return;
            if ("launchMode" in e && (0, o.isStudioLaunchMode)(e.launchMode)) {
                t.src = I("/download/studio"), C(null);
                return
            }
            t.referrerPolicy = "no-referrer";
            let a = i.window.location.href;
            t.src = `${I("/download/client")}${await (0,r.getInstallerDeeplinkQueryParams)(a)}`
        };
        return (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("iframe", {
                ref: Z,
                hidden: !0,
                title: "Roblox installer"
            }), null == E ? null : (0, t.jsx)(b, {
                download: () => R(E.params),
                launchGame: E.launch,
                unmount: () => {
                    C(null)
                }
            }), N ? (0, t.jsx)(f, {
                unmount: () => {
                    w(!1)
                }
            }) : null, S ? (0, t.jsx)(A, {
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
    let p = (0, o.fileDesc)("CiBldmVudHN0cmVhbS93ZWIvd2ViX3ZpdGFscy5wcm90bxIXZXZlbnRzdHJlYW0uZXZlbnRpbmdlc3QitQUKCVdlYlZpdGFscxInCg9sb2NhbF90aW1lc3RhbXAYASABKAlCCaK+kgEECgJsdEgAiAEBEi0KD3VzZXJfZXZlbnRfYmFzZRgCIAEoCzIULmV2ZW50LlVzZXJFdmVudEJhc2USHgoEcGFnZRgDIAEoCUILor6SAQYKBHBhZ2VIAYgBARIcCgN1cmwYBCABKAlCCqK+kgEFCgN1cmxIAogBARIfCgZsY3BfbXMYBSABKAFCCqK+kgEFCgNsY3BIA4gBARIfCgZmY3BfbXMYBiABKAFCCqK+kgEFCgNmY3BIBIgBARIhCgd0dGZiX21zGAcgASgBQguivpIBBgoEdHRmYkgFiAEBEhwKA2NscxgIIAEoAUIKor6SAQUKA2Nsc0gGiAEBEh8KBmlucF9tcxgJIAEoAUIKor6SAQUKA2lucEgHiAEBEjMKD3JlbmRlcl9wbGF0Zm9ybRgKIAEoCUIVor6SARAKDnJlbmRlclBsYXRmb3JtSAiIAQE6ygHK/JIBIwoMaW5nZXN0X3Byb3RvEgp3ZWJfdml0YWxzIgdkcyxob3Vy2vySAQYIiCcQgATi/JIBUCIDd3d3OjMKBFVzZXISDUNvbnN1bWVyIEFwcHMaGVBsYXRmb3JtcyAtIFdlYiAmIEJhY2tlbmQguRNCCyNjcC1iYWNrZW5kSgdQSDNQS01Y6vySATYKIGV2ZW50c3RyZWFtL3dlYi93ZWJfdml0YWxzLnByb3RvEhAKA3d3dxIJd2ViVml0YWxzGAf6/JIBAggBQhIKEF9sb2NhbF90aW1lc3RhbXBCBwoFX3BhZ2VCBgoEX3VybEIJCgdfbGNwX21zQgkKB19mY3BfbXNCCgoIX3R0ZmJfbXNCBgoEX2Nsc0IJCgdfaW5wX21zQhIKEF9yZW5kZXJfcGxhdGZvcm1COlo4Z2l0aHViLnJieC5jb20vcm9ibG94L3NjaGVtYS1wcm90b2dlbi9nby9ldmVudHN0cmVhbS93ZWJiBnByb3RvMw", [d.file_event_event_field_options, u, m.file_eventstream_core_hive_table_message_options]),
        g = (0, c.messageDesc)(p, 0);
    var h = e.i(868275),
        b = e.i(400661),
        f = e.i(343549),
        A = e.i(950814);
    e.i(508484), e.i(787386), e.i(778365);
    let I = (0, o.fileDesc)("ChVnb29nbGUvYXBpL2h0dHAucHJvdG8SCmdvb2dsZS5hcGkiVAoESHR0cBIjCgVydWxlcxgBIAMoCzIULmdvb2dsZS5hcGkuSHR0cFJ1bGUSJwofZnVsbHlfZGVjb2RlX3Jlc2VydmVkX2V4cGFuc2lvbhgCIAEoCCKBAgoISHR0cFJ1bGUSEAoIc2VsZWN0b3IYASABKAkSDQoDZ2V0GAIgASgJSAASDQoDcHV0GAMgASgJSAASDgoEcG9zdBgEIAEoCUgAEhAKBmRlbGV0ZRgFIAEoCUgAEg8KBXBhdGNoGAYgASgJSAASLwoGY3VzdG9tGAggASgLMh0uZ29vZ2xlLmFwaS5DdXN0b21IdHRwUGF0dGVybkgAEgwKBGJvZHkYByABKAkSFQoNcmVzcG9uc2VfYm9keRgMIAEoCRIxChNhZGRpdGlvbmFsX2JpbmRpbmdzGAsgAygLMhQuZ29vZ2xlLmFwaS5IdHRwUnVsZUIJCgdwYXR0ZXJuIi8KEUN1c3RvbUh0dHBQYXR0ZXJuEgwKBGtpbmQYASABKAkSDAoEcGF0aBgCIAEoCUJqCg5jb20uZ29vZ2xlLmFwaUIJSHR0cFByb3RvUAFaQWdvb2dsZS5nb2xhbmcub3JnL2dlbnByb3RvL2dvb2dsZWFwaXMvYXBpL2Fubm90YXRpb25zO2Fubm90YXRpb25z+AEBogIER0FQSWIGcHJvdG8z");
    var v = e.i(675618);
    let y = (0, o.fileDesc)("Chxnb29nbGUvYXBpL2Fubm90YXRpb25zLnByb3RvEgpnb29nbGUuYXBpOksKBGh0dHASHi5nb29nbGUucHJvdG9idWYuTWV0aG9kT3B0aW9ucxiwyrwiIAEoCzIULmdvb2dsZS5hcGkuSHR0cFJ1bGVSBGh0dHBCbgoOY29tLmdvb2dsZS5hcGlCEEFubm90YXRpb25zUHJvdG9QAVpBZ29vZ2xlLmdvbGFuZy5vcmcvZ2VucHJvdG8vZ29vZ2xlYXBpcy9hcGkvYW5ub3RhdGlvbnM7YW5ub3RhdGlvbnOiAgRHQVBJYgZwcm90bzM", [I, v.file_google_protobuf_descriptor]),
        E = (0, o.fileDesc)("Cllyb2Jsb3gvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvdjEvZXhwZXJpZW5jZV9zaWduYWxzX2luZ2VzdC5wcm90bxI5cm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxIoIBCgVFdmVudBIOCgZzb3VyY2UYASABKAkSDwoHcGF5bG9hZBgCIAEoDBJYCgpyb2Jsb3hfY3R4GAMgASgLMkQucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlJvYmxveEN0eCKfAQoJUm9ibG94Q3R4EmIKB2hlYWRlcnMYASADKAsyUS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4LkhlYWRlcnNFbnRyeRouCgxIZWFkZXJzRW50cnkSCwoDa2V5GAEgASgJEg0KBXZhbHVlGAIgASgJOgI4ASJLCgZTb3VyY2USDAoEbmFtZRgBIAEoCRITCgtrYWZrYV90b3BpYxgCIAEoCRIPCgdibG9ja2VkGAMgASgIEg0KBW5vdGVzGAQgASgJIl0KB1NvdXJjZXMSUgoHc291cmNlcxgBIAMoCzJBLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5Tb3VyY2UiGwoIUmVzcG9uc2USDwoHbWVzc2FnZRgCIAEoCULPAQo9Y29tLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MUIcRXhwZXJpZW5jZVNpZ25hbHNJbmdlc3RQcm90b1ABWjJleHBlcmllbmNlc2lnbmFsc2luZ2VzdC9leHBlcmllbmNlc2lnbmFsc2luZ2VzdC92MaoCOVJvYmxveC5FeHBlcmllbmNlU2lnbmFsc0luZ2VzdC5FeHBlcmllbmNlU2lnbmFsc0luZ2VzdC5WMWIGcHJvdG8z"),
        C = (0, o.fileDesc)("Ch1yb2Jsb3gvcHJvdG9idWYvb3B0aW9ucy5wcm90bxIPcm9ibG94LnByb3RvYnVmIoQBChZTZXJ2aWNlQ29udHJhY3RPcHRpb25zEg8KB3B1Ymxpc2gYASABKAgSIwobY3NoYXJwX2dlbmVyYXRlX3NlcnZlcl9zdHViGAIgASgIEjQKLGludDY0X2lkX3dyYXBwZXJfZW50aXR5X2lkX2NzaGFycF9jb252ZXJzaW9uGAMgASgJOnQKEXNlcnZpY2VfY29udHJhY3RzEhwuZ29vZ2xlLnByb3RvYnVmLkZpbGVPcHRpb25zGNCGAyABKAsyJy5yb2Jsb3gucHJvdG9idWYuU2VydmljZUNvbnRyYWN0T3B0aW9uc1IQc2VydmljZUNvbnRyYWN0czo9CglzZW5zaXRpdmUSHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGNGGAyABKAhSCXNlbnNpdGl2ZTpACglzcWxfdmFsdWUSIS5nb29nbGUucHJvdG9idWYuRW51bVZhbHVlT3B0aW9ucxji1AMgASgJUghzcWxWYWx1ZUIRWg9yb2Jsb3gvcHJvdG9idWZiBnByb3RvMw", [v.file_google_protobuf_descriptor]),
        N = (0, o.fileDesc)("Cl1yb2Jsb3gvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvdjEvZXhwZXJpZW5jZV9zaWduYWxzX2luZ2VzdF9hcGkucHJvdG8SOXJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MSJkChBTZW5kQmF0Y2hSZXF1ZXN0ElAKBmV2ZW50cxgBIAMoCzJALnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5FdmVudCITChFTZW5kQmF0Y2hSZXNwb25zZSKZAgoZU2VuZE9wdGltaXplZEJhdGNoUmVxdWVzdBJyCgtzdWJfYmF0Y2hlcxgBIAMoCzJdLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5TZW5kT3B0aW1pemVkQmF0Y2hSZXF1ZXN0LlN1YkJhdGNoGocBCghTdWJCYXRjaBIOCgZzb3VyY2UYASABKAkSEAoIcGF5bG9hZHMYAiADKAwSWQoLcm9ibG94X2N0eHMYAyADKAsyRC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4IhwKGlNlbmRPcHRpbWl6ZWRCYXRjaFJlc3BvbnNlIpYBChdTZW5kVW5pZm9ybUJhdGNoUmVxdWVzdBIOCgZzb3VyY2UYASABKAkSEAoIcGF5bG9hZHMYAiADKAwSWQoLcm9ibG94X2N0eHMYAyADKAsyRC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4IhoKGFNlbmRVbmlmb3JtQmF0Y2hSZXNwb25zZSJjChBTZW5kRXZlbnRSZXF1ZXN0Ek8KBWV2ZW50GAEgASgLMkAucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkV2ZW50IhMKEVNlbmRFdmVudFJlc3BvbnNlIhQKEkxpc3RTb3VyY2VzUmVxdWVzdCJpChNMaXN0U291cmNlc1Jlc3BvbnNlElIKB3NvdXJjZXMYASADKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlIiAKEEdldFNvdXJjZVJlcXVlc3QSDAoEbmFtZRgBIAEoCSJmChFHZXRTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlImgKE0NyZWF0ZVNvdXJjZVJlcXVlc3QSUQoGc291cmNlGAEgASgLMkEucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNvdXJjZSJpChRDcmVhdGVTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlIo0BChNVcGRhdGVTb3VyY2VSZXF1ZXN0EgwKBG5hbWUYASABKAkSGAoLa2Fma2FfdG9waWMYAiABKAlIAIgBARIUCgdibG9ja2VkGAMgASgISAGIAQESEgoFbm90ZXMYBCABKAlIAogBAUIOCgxfa2Fma2FfdG9waWNCCgoIX2Jsb2NrZWRCCAoGX25vdGVzImkKFFVwZGF0ZVNvdXJjZVJlc3BvbnNlElEKBnNvdXJjZRgBIAEoCzJBLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5Tb3VyY2UiIwoTRGVsZXRlU291cmNlUmVxdWVzdBIMCgRuYW1lGAEgASgJIicKFERlbGV0ZVNvdXJjZVJlc3BvbnNlEg8KB2RlbGV0ZWQYASABKAgiIgoSVG91Y2hTb3VyY2VSZXF1ZXN0EgwKBG5hbWUYASABKAkiaAoTVG91Y2hTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlMqgQChpFeHBlcmllbmNlU2lnbmFsc0luZ2VzdEFQSRK9AQoJU2VuZEJhdGNoEksucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRCYXRjaFJlcXVlc3QaTC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZEJhdGNoUmVzcG9uc2UiFYLT5JMCDyIKL3YxL2V2ZW50czoBKhLiAQoSU2VuZE9wdGltaXplZEJhdGNoElQucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRPcHRpbWl6ZWRCYXRjaFJlcXVlc3QaVS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZE9wdGltaXplZEJhdGNoUmVzcG9uc2UiH4LT5JMCGSIUL3YxL2V2ZW50cy9vcHRpbWl6ZWQ6ASoS2gEKEFNlbmRVbmlmb3JtQmF0Y2gSUi5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZFVuaWZvcm1CYXRjaFJlcXVlc3QaUy5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZFVuaWZvcm1CYXRjaFJlc3BvbnNlIh2C0+STAhciEi92MS9ldmVudHMvdW5pZm9ybToBKhLEAQoJU2VuZEV2ZW50Eksucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRFdmVudFJlcXVlc3QaTC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZEV2ZW50UmVzcG9uc2UiHILT5JMCFiIRL3YxL2V2ZW50cy9zaW5nbGU6ASoSwQEKC0xpc3RTb3VyY2VzEk0ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkxpc3RTb3VyY2VzUmVxdWVzdBpOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5MaXN0U291cmNlc1Jlc3BvbnNlIhOC0+STAg0SCy92MS9zb3VyY2VzEsIBCglHZXRTb3VyY2USSy5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuR2V0U291cmNlUmVxdWVzdBpMLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5HZXRTb3VyY2VSZXNwb25zZSIagtPkkwIUEhIvdjEvc291cmNlcy97bmFtZX0SxwEKDENyZWF0ZVNvdXJjZRJOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5DcmVhdGVTb3VyY2VSZXF1ZXN0Gk8ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkNyZWF0ZVNvdXJjZVJlc3BvbnNlIhaC0+STAhAiCy92MS9zb3VyY2VzOgEqEs4BCgxVcGRhdGVTb3VyY2USTi5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuVXBkYXRlU291cmNlUmVxdWVzdBpPLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5VcGRhdGVTb3VyY2VSZXNwb25zZSIdgtPkkwIXMhIvdjEvc291cmNlcy97bmFtZX06ASoSywEKDERlbGV0ZVNvdXJjZRJOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5EZWxldGVTb3VyY2VSZXF1ZXN0Gk8ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkRlbGV0ZVNvdXJjZVJlc3BvbnNlIhqC0+STAhQqEi92MS9zb3VyY2VzL3tuYW1lfRLOAQoLVG91Y2hTb3VyY2USTS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuVG91Y2hTb3VyY2VSZXF1ZXN0Gk4ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlRvdWNoU291cmNlUmVzcG9uc2UiIILT5JMCGiIYL3YxL3NvdXJjZXMve25hbWV9L3RvdWNoQtgBCj1jb20ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxQh9FeHBlcmllbmNlU2lnbmFsc0luZ2VzdEFwaVByb3RvUAFaMmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0L2V4cGVyaWVuY2VzaWduYWxzaW5nZXN0L3YxqgI5Um9ibG94LkV4cGVyaWVuY2VTaWduYWxzSW5nZXN0LkV4cGVyaWVuY2VTaWduYWxzSW5nZXN0LlYxgrUYAggBYgZwcm90bzM", [y, E, C]),
        w = (0, c.messageDesc)(N, 2),
        S = (0, c.messageDesc)(N, 2, 0),
        x = (0, c.messageDesc)(N, 6);
    var V = class {
            async sendEvent(e, t) {
                try {
                    let a = (0, b.toBinary)(e, (0, f.create)(e, t), {
                            writeUnknownFields: !1
                        }),
                        n = (0, f.create)(x, {
                            event: {
                                source: e.typeName,
                                payload: a
                            }
                        }),
                        r = await fetch(`${this.baseUrl}/v1/events/single`, {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf",
                                "Content-Encoding": "gzip"
                            },
                            body: (0, A.gzipSync)((0, b.toBinary)(x, n, {
                                writeUnknownFields: !1
                            })),
                            credentials: "include",
                            keepalive: !0
                        });
                    if (!r.ok) throw Error(`status ${r.status}`)
                } catch (e) {
                    console.error("EventStream failed to send event:", e)
                }
            }
            async sendBatch(e) {
                try {
                    let t = new Map;
                    for (let a of e) {
                        let e = a.schema.typeName;
                        t.has(e) || t.set(e, []), t.get(e).push(a)
                    }
                    let a = Array.from(t.entries()).map(e => {
                            let [t, a] = e, n = a.map(e => {
                                let {
                                    schema: t,
                                    msg: a
                                } = e;
                                return (0, b.toBinary)(t, (0, f.create)(t, a), {
                                    writeUnknownFields: !1
                                })
                            });
                            return (0, f.create)(S, {
                                source: t,
                                payloads: n
                            })
                        }),
                        n = (0, f.create)(w, {
                            subBatches: a
                        }),
                        r = await fetch(`${this.baseUrl}/v1/events/optimized`, {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf",
                                "Content-Encoding": "gzip"
                            },
                            body: (0, A.gzipSync)((0, b.toBinary)(w, n, {
                                writeUnknownFields: !1
                            })),
                            credentials: "include",
                            keepalive: !0
                        });
                    if (!r.ok) throw Error(`status ${r.status}`)
                } catch (e) {
                    console.error("EventStream failed to send batch events:", e)
                }
            }
            constructor({
                baseUrl: e = "https://apis.roblox.com"
            } = {}) {
                (0, h._)(this, "baseUrl", void 0), this.baseUrl = e.replace(/\/$/, "") + "/experience-signals-ingest/public"
            }
        },
        Z = e.i(559659),
        R = e.i(358239);
    let T = (0, Z.createFireTelemetryHistogram)("WWW_PageTelemetry", {}),
        L = {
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
        P = /[^A-Za-z0-9_]/g,
        F = {
            ttfb: "TTFB",
            fcp: "FCP",
            lcp: "LCP",
            inp: "INP",
            cls: "CLS",
            interactive: "Interactive",
            paintToInteractive: "PaintToInteractive"
        };
    var X = e.i(245837);
    let B = () => ({
            started: !1,
            pageName: void 0,
            measurements: {},
            hydratedAt: void 0,
            sent: !1
        }),
        k = B(),
        G = e => t => {
            k.measurements[e] = {
                value: t.value
            }
        };
    e.s(["default", 0, function(e) {
        let {
            pageName: o
        } = e;
        return (0, n.useEffect)(() => {
            k.started || (k.started = !0, k.pageName = o, k.hydratedAt = i.document?.visibilityState !== "hidden" || "prerendering" in i.document && !0 === i.document.prerendering ? performance.now() : void 0, (0, r.onLCP)(G("lcp")), (0, r.onFCP)(G("fcp")), (0, r.onTTFB)(G("ttfb")), (0, r.onCLS)(G("cls")), (0, r.onINP)(G("inp")))
        }, []), (0, n.useEffect)(() => {
            let e = () => {
                "hidden" === document.visibilityState && (() => {
                    if (k.sent) return;
                    k.sent = !0;
                    let {
                        measurements: e,
                        hydratedAt: n
                    } = k, r = function(e) {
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
                            p = n.inp?.value;
                        if ([c, d, u, m, p].some(e => "number" == typeof e)) try {
                            ((null == t || a !== e) && (t = new V({
                                baseUrl: e
                            }), a = e), t).sendEvent(g, {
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
                                    inpMs: p,
                                    renderPlatform: o
                                }).catch(() => {}),
                                function(e, t, a) {
                                    if (!e) return;
                                    let n = (void 0 === t || "" === t ? "Unknown" : t).replace(P, "_");
                                    if (Math.random() >= (L[n] ?? .05)) return;
                                    let {
                                        appType: r,
                                        browser: i,
                                        deviceType: l,
                                        operatingSystem: s
                                    } = (0, R.getDeviceClient)(), o = {
                                        appType: r,
                                        browser: i,
                                        host: a,
                                        deviceType: l,
                                        os: s
                                    }, c = !1;
                                    for (let [t, a] of Object.entries(F)) {
                                        let r = e[t]?.value;
                                        "number" == typeof r && (T(`PagePerf_${a}_${n}`, o, r), c = !0)
                                    }
                                    c && (0, Z.flushTelemetryHistograms)()
                                }(n, l, o)
                        } catch (e) {
                            console.error("[PERF] Failed to send web vitals:", e)
                        }
                    }(X.default.apiGatewayUrl, e, (0, l.getCurrentUser)()?.id, o, k.pageName, "nextjs")
                })()
            };
            return document.addEventListener("visibilitychange", e), () => {
                document.removeEventListener("visibilitychange", e)
            }
        }, [o]), null
    }, "resetDocumentLoadForTests", 0, () => {
        k = B()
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
    var p = e.i(874296);
    let g = p.object({
            cooldownPeriodInMs: p.number()
        }),
        h = p.object({
            id: p.string(),
            agreementType: p.string(),
            clientType: p.literal(["Web"]),
            regulationType: p.string(),
            displayUrl: p.string(),
            agreementBodyText: p.nullish(p.string()),
            action: p.optional(p.string())
        }),
        b = p.array(h),
        f = c.AsyncResult.fn(async e => {
            let t = d.getItem("userAgreements");
            if (t?.version === 0) {
                let a = t.data[e];
                if (null != a) {
                    let {
                        cooldownPeriodInMs: e
                    } = await u.get((0, m.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-agreements-policy"), g, {
                        credentials: "include"
                    }).getOrDefault({
                        cooldownPeriodInMs: 864e5
                    });
                    if (Date.now() < a + e) return (0, c.ok)([])
                }
            }
            return u.get((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/agreements-resolution/web"), b, {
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
        A = {
            TermsOfService: "Modal.Agreement.TermsOfService",
            PrivacyPolicy: "Modal.Agreement.PrivacyPolicy",
            RiderTerms: "Modal.Agreement.RiderTerms",
            ChildrenPrivacyPolicy: "Modal.Agreement.ChildrenPrivacyPolicy"
        };
    e.s(["default", 0, function(e) {
        let {
            userId: c
        } = e, d = (0, o.useTranslations)("CommonUI.UserAgreements"), {
            data: p
        } = (0, n.useQuery)({
            queryKey: ["outstanding-user-agreements", c],
            queryFn: () => f(c).getOrThrow(),
            staleTime: 1 / 0
        }), g = (0, a.useMutation)({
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
        }), h = p?.find(e => null != e.agreementBodyText)?.agreementBodyText;
        return null == p || 0 === p.length || g.isSuccess ? null : (0, t.jsx)(i.Dialog, {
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
                        children: h ?? d("Modal.Body")
                    }), (0, t.jsx)("ul", {
                        className: "flex flex-col gap-medium",
                        children: p.map(e => {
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
                                    children: Object.hasOwn(A, n) ? d(A[n]) : r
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
                        isDisabled: g.isPending,
                        onClick: () => {
                            g.isPending || g.mutate(p)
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

//# debugId=9b8e897e-b0f4-c724-f7e0-903403196c76
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0.m2xrezpp-hn.js.map