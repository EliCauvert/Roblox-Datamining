;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "7376e6df-714a-112d-8942-78c2f4743864")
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
        u = new r.QueryClient({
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
                client: u,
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
        u = e.i(965707),
        d = e.i(801827),
        c = e.i(536982),
        m = e.i(690255);
    let g = (0, o.default)(() => e.A(31611), {
            loadableGenerated: {
                modules: [358424]
            }
        }),
        p = "{privacyPolicyLink}";

    function h(e) {
        let {
            cookiePolicy: n,
            onClose: r
        } = e, [i, l] = (0, a.useState)(!1), {
            wwwRoblox: o
        } = (0, c.usePageBaseUrls)(), h = (0, d.useTranslations)("Feature.Tracking"), f = (0, d.useTranslations)("CommonUI.Controls"), b = h("Description.CookieBannerContent", {
            privacyPolicyLink: p
        }), A = b.indexOf(p), y = e => {
            (0, s.setUserConsent)(e, n.NonEssentialCookieList), r()
        };
        return (0, t.jsxs)("div", {
            className: "sticky bottom-[0] [z-index:1] bg-surface-100",
            children: [(0, t.jsxs)("div", {
                className: "flex flex-col gap-small padding-large",
                children: [(0, t.jsxs)("p", {
                    className: "text-body-medium content-default",
                    children: [b.substring(0, A), (0, t.jsx)(m.Link, {
                        href: o.withPath("/info/privacy"),
                        target: "_blank",
                        rel: "noreferrer",
                        className: "content-link",
                        children: h("Description.PrivacyPolicy")
                    }), b.substring(A + p.length)]
                }), (0, t.jsxs)("div", {
                    className: "flex justify-between",
                    children: [(0, t.jsx)(u.Button, {
                        variant: "Link",
                        onClick: () => {
                            l(!0)
                        },
                        children: h("Action.SetCookieOptions")
                    }), (0, t.jsxs)("div", {
                        className: "flex gap-large",
                        children: [(0, t.jsx)(u.Button, {
                            variant: "Standard",
                            onClick: () => {
                                y([])
                            },
                            children: f("Action.DeclineAll")
                        }), (0, t.jsx)(u.Button, {
                            variant: "Emphasis",
                            onClick: () => {
                                y(n.NonEssentialCookieList)
                            },
                            children: f("Action.AcceptAll")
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
                data: u,
                isLoading: d
            } = (0, n.useQuery)({
                queryKey: ["cookie-policy"],
                queryFn: () => (0, l.getCookiePolicy)().getOrThrow(),
                enabled: !o,
                staleTime: 1 / 0
            }),
            [c, m] = (0, a.useState)(!1),
            g = u?.ShouldDisplayCookieBannerV3 && u.EssentialCookieList.length > 0,
            p = !o && !d && !g;
        return (0, a.useEffect)(() => {
            p && null != u && (0, s.setUserConsent)(u.NonEssentialCookieList, u.NonEssentialCookieList)
        }, [p, u]), o || !g || c ? null : (0, t.jsx)(h, {
            cookiePolicy: u,
            onClose: () => {
                m(!0)
            }
        })
    }], 809094)
}, 963157, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        n = e.i(965707),
        r = e.i(635134),
        i = e.i(929214),
        l = e.i(652032),
        s = e.i(254664),
        o = e.i(190230),
        u = e.i(213316),
        d = e.i(23493),
        c = e.i(7284);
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
        h = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        f = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        b = {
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
                leadingIconNode: y,
                trailingIconNode: v,
                hasError: w,
                error: C,
                helperText: x,
                size: I,
                variant: S = "Standard",
                isRequired: E,
                isDisabled: P,
                className: T,
                style: B,
                inputContainerClassName: N,
                inputContainerClassStyle: k,
                id: L,
                ...R
            } = e, j = (0, o.default)(), F = L || j, D = `${F}-description`, _ = I ?? "Large", U = w || !!C, G = C || x, O = (0, a.useMemo)(() => i ? a.default.createElement(s.Icon, {
                name: i,
                size: _,
                className: "content-emphasis",
                "data-testid": "text-input-leading-icon"
            }) : y, [i, y, _]), M = (0, a.useMemo)(() => A ? a.default.createElement(s.Icon, {
                name: A,
                size: _,
                className: "content-emphasis",
                "data-testid": "text-input-trailing-icon"
            }) : v, [_, A, v]), V = n ? a.default.createElement("label", {
                htmlFor: F,
                className: (0, c.default)(f[_], "content-emphasis")
            }, n, E && a.default.createElement(a.default.Fragment, null, " ", a.default.createElement("span", {
                className: "content-default"
            }, "*"))) : null;
            return a.default.createElement("div", {
                "data-testid": "text-input-wrapper",
                className: (0, c.default)(`flex width-full flex-col gap-small ${T}`, {
                    [l.disabledOpacity]: P
                }),
                style: B
            }, V && (r ? a.default.createElement("div", {
                className: "flex items-center gap-xsmall"
            }, V, a.default.createElement(u.LabelTooltip, r)) : V), a.default.createElement("div", {
                "data-testid": "text-input-container",
                className: (0, c.default)("foundation-web-input flex items-center width-full", d.INPUT_STROKE_BY_VARIANT[S], d.INPUT_BACKGROUND_BY_VARIANT[S], N, p[_], h[_], m[_], g[_], U ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                style: k
            }, O, a.default.createElement("input", {
                type: "text",
                id: F,
                ref: t,
                className: (0, c.default)("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", b[_]),
                style: {
                    appearance: "none"
                },
                "aria-invalid": U,
                "aria-describedby": G ? D : void 0,
                required: E,
                ...R,
                disabled: P
            }), M), G && a.default.createElement("span", {
                id: D,
                className: (0, c.default)("text-caption-small", {
                    "content-system-alert": U,
                    "content-default": !U
                })
            }, G))
        });
    A.displayName = "TextInput";
    let y = "configurewebapps:overrideschanged",
        v = e => {
            let {
                fields: l
            } = e, s = (0, a.useCallback)(() => l.map(e => e.read()), [l]), [o, u] = (0, a.useState)(s), [d, c] = (0, a.useState)(o), [m, g] = (0, a.useState)(!1), p = o.some(e => "" !== e), h = (0, a.useRef)(o);
            h.current = o;
            let f = (0, a.useCallback)(() => {
                let e = s(),
                    t = h.current;
                e.every((e, a) => e === t[a]) || (c(a => a.map((a, n) => a === t[n] ? e[n] ?? "" : a)), u(e), g(!0))
            }, [s]);
            (0, a.useEffect)(() => (window.addEventListener(y, f), () => {
                window.removeEventListener(y, f)
            }), [f]);
            let b = (e, t) => {
                    let a = l[e];
                    if (null == a) return;
                    a.write(t), g(!0);
                    let n = a.read(),
                        r = t => t.map((t, a) => a === e ? n : t);
                    u(r), c(r)
                },
                v = l.map((e, t) => m || !o[t] ? null : e.warning?.(o[t]) ?? null),
                w = l.map((e, t) => o[t] ? `${e.summaryLabel}: ${o[t]}${v[t]?" (not served)":""}` : "").filter(Boolean).join(" · ");
            return (0, t.jsx)("div", {
                className: "env-overrides-overlay flex bg-surface-100 radius-medium",
                children: (0, t.jsxs)(i.Popover, {
                    onOpenChange: e => {
                        e && f()
                    },
                    children: [(0, t.jsx)(i.PopoverTrigger, {
                        asChild: !0,
                        children: (0, t.jsx)(n.Button, {
                            size: "Small",
                            variant: p ? "Alert" : "Standard",
                            icon: p ? "icon-filled-triangle-exclamation" : "icon-regular-gear",
                            children: p ? w : "env"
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
                                    c(e => e.map((e, n) => n === a ? t : e))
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
                                        b(a, d[a] ?? "")
                                    },
                                    children: "Set"
                                }), (0, t.jsx)(n.Button, {
                                    size: "Small",
                                    variant: "Standard",
                                    onClick: () => {
                                        b(a, "")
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
    var w = e.i(357355),
        C = e.i(586588),
        x = e.i(940311);
    let I = "mrrouter-env",
        S = /^(\d+)-/,
        E = /@(\d+)-/,
        P = {
            label: "MrRouter env",
            summaryLabel: "env",
            placeholder: "e.g. 19563-website-ne",
            emptyText: "default routing",
            read: x.getMrRouterEnvName,
            write: e => {
                (0, x.setMrRouterEnvName)(e), window.dispatchEvent(new Event(y))
            },
            warning: e => {
                let t = S.exec(e)?.[1],
                    a = w.document?.getElementById("rbx-sentry-config")?.dataset.release;
                return null == t || null == a || "" === a || E.exec(a)?.[1] === t ? null : `This page came from ${a}, not ${e}. The env may be missing, expired, or still deploying.`
            }
        },
        T = [P];
    e.s(["default", 0, function() {
        let [e, n] = (0, a.useState)(!1);
        return (0, a.useEffect)(() => {
            var e;
            let t, a, r;
            (null == (r = null == w.window ? null : (e = w.window.location.href, t = C.AnyUrl.parse(e).getOrNull(), a = t?.searchParams.get(I), null == t || null == a ? null : ((0, x.setMrRouterEnvName)(a.trim()), t.withSearchParams(t.searchParams.copyAndDelete(I)).toString()))) || (w.window?.location.replace(r), 0)) && (window.MrRouter = {
                getEnvName: x.getMrRouterEnvName,
                setEnvName: e => {
                    P.write(e ?? "")
                }
            }, n(!("Cypress" in window)))
        }, []), e ? (0, t.jsx)(v, {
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
        u = e.i(801827);
    let d = {
        src: e.i(407175).default,
        width: 60,
        height: 29,
        blurWidth: 8,
        blurHeight: 4,
        blurDataURL: "data:image/webp;base64,UklGRg4BAABXRUJQVlA4TAEBAAAvB8AAEM1VICICHgiwCQAAAIANAFQAAAIACgcAAAAAAAAAAABAAAAAAAAAAQEQkIBAhEgAqAMAAPBAgE0AAAAAzv8VckQCFAoAAAAAAAAAAAAAAAAAAAAAAAAAAQAAAqAACsUcoPJAAEgAAAAAzr89A0OYwYC3AWADAAAAGAAAAAAAAAAAAAAAAGAAhgwAZrYB8HsgBCcAAAAA538PAKABAAAAAAAAAAAAAAAqAABiAAAAAAAAAAAAAAAADQBAplquJLrWnfUvV1rWZwQN//F8EmmH0srZFcM7alhirvGhF8Uc0s866EDBFzY00sN3gSB5hZ6wAyW17l1BdSRju1E/GgA="
    };

    function c() {
        let e = (0, u.useTranslations)("CommonUI.Features");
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
            children: (0, t.jsx)(c, {})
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
            children: (0, t.jsx)(c, {})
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
            [o, u] = (0, a.useState)(!1),
            d = () => {
                u(!1)
            };
        return null != n && n.EssentialCookieList.length > 0 ? (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("button", {
                type: "button",
                onClick: () => {
                    u(!0)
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
        } = e, u = (0, n.usePath)();
        return null != a || l.has(r(u)) ? (0, t.jsx)(s, {
            userId: a,
            isSignUpOrLandingPage: i.has(r(u)),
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
        u = e => {
            e()
        },
        d = !1,
        c = {
            mount: () => {
                d = !0, u(() => i.default.mountSearchLanding())
            },
            show: e => {
                u(() => i.default.showSearchLanding(e))
            },
            updateSessionInfo: e => {
                u(() => i.default.updateSessionInfo(e))
            }
        };
    e.s(["default", 0, function() {
        let [e, a] = (0, n.useState)(null), i = (0, n.useRef)(!1), u = (0, n.useRef)(null);
        (0, n.useEffect)(() => {
            let e = () => {
                    let e = document.getElementById("search-landing-root");
                    null === e ? (0, l.fireEvent)("SearchLandingPageMountError") : a(e)
                },
                t = e => {
                    i.current || (u.current = (e => {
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
            if (i.current = !0, null !== u.current) {
                let e = u.current;
                u.current = null, c.show(e)
            }
        }, []);
        return e ? (0, r.createPortal)((0, t.jsx)(s, {
            onReady: m
        }), e) : null
    }, "resetMountRequestForTests", 0, () => {
        d = !1
    }, "searchLandingCapability", 0, c])
}, 776771, e => {
    "use strict";
    let t;
    var a, n = e.i(809804),
        r = e.i(865581),
        i = e.i(371847),
        l = e.i(285586),
        s = e.i(708923);
    e.i(350223);
    var o = e.i(874296),
        u = e.i(646424),
        d = e.i(552566),
        c = e.i(587541),
        m = e.i(116163),
        g = e.i(519003),
        p = e.i(380952),
        h = e.i(217827),
        f = e.i(360702),
        b = e.i(645020),
        A = e.i(932598),
        y = e.i(396672),
        v = e.i(806815),
        w = e.i(242102),
        C = e.i(663373),
        x = e.i(431545);
    let I = (e, t) => ["trustedFriendAction", e, t?.join(",") ?? void 0],
        S = "RemoveTrustedConnection",
        E = "AddTrustedConnectionViaLink",
        P = "AddTrustedFriendDoubleOptin",
        T = "AddTrustedFriendWithVpc",
        B = "AcceptTrustedFriendViaLinkWithVpcRecipient",
        N = "AcceptTrustedFriendWithVpcRecipient",
        k = "AcceptTrustedFriendViaLink",
        L = "AcceptTrustedFriend",
        R = "PendingTrustedConnection",
        j = "PendingIncomingTrustedConnection",
        F = {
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
        D = "Friends",
        _ = "RequestReceived",
        U = "TrustedFriends",
        G = "NotFriends",
        O = {
            [S]: U,
            [E]: G,
            [P]: D,
            [T]: D,
            [R]: D,
            [B]: _,
            [N]: _,
            [k]: _,
            [L]: _,
            [j]: _
        },
        M = "trustedFriendsOk",
        V = "sendTrustedFriendRequest",
        X = "acceptTrustedFriend",
        K = "acceptTrustedFriendViaLink",
        W = "vpcUpsell",
        Z = "vpcLinkRecipientUpsell",
        Q = "noop",
        Y = "addViaLinkEmpty",
        J = {
            [S]: {
                primary: {
                    textKey: "Action.OK"
                },
                handler: M
            },
            [E]: {
                primary: {
                    textKey: "Button.AddViaLink"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: Y
            },
            [P]: {
                primary: {
                    textKey: "Action.Add"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: V
            },
            [T]: {
                primary: {
                    textKey: "Action.Add",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: W
            },
            [N]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: W
            },
            [k]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: K
            },
            [L]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: X
            },
            [B]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: Z
            },
            [R]: {
                primary: {
                    textKey: "Action.Add",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: Q
            },
            [j]: {
                primary: {
                    textKey: "Action.Accept",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: Q
            }
        },
        q = {
            [D]: {
                title: "TrustedFriend.Label.AddTrustedFriend",
                description: "Description.DoMoreWithTrustedFriends"
            },
            [G]: {
                title: "TrustedFriend.Label.AddTrustedFriend",
                description: "Description.DoMoreWithTrustedFriends"
            },
            [_]: {
                title: "TrustedFriend.AddBack.Header",
                description: "TrustedFriends.InfoLabel.FriendsRename"
            },
            ShareLinkReceiver: {
                title: "TrustedFriend.AddBack.Header",
                description: "TrustedFriends.InfoLabel.FriendsRename"
            },
            [U]: {
                title: "TrustedFriend.Info.Modal.Header",
                description: "Description.YouCanDoMoreWithTrustedFriends"
            }
        };
    var H = e.i(391855);
    let z = (0, i.createContext)(null),
        $ = () => {
            let e = (0, i.useContext)(z);
            if (null == e) throw Error("TrustedFriendsModal needs a TrustedFriendsModalHostContext provider");
            return e
        };
    var ee = e.i(245837),
        et = e.i(10224);
    let ea = () => `${ee.default.friendsApi}/v1`,
        en = () => ({
            retryable: !0,
            withCredentials: !0
        });
    async function er(e) {
        let t = {
                url: `${ea()}/users/${e}/accept-trusted-friend-request`,
                ...en()
            },
            {
                data: a
            } = await et.post(t, {});
        return a
    }
    async function ei(e, t) {
        let a = t ? `?source=${encodeURIComponent(t)}` : "",
            n = {
                url: `${ea()}/users/${e}/send-trusted-friend-request${a}`,
                ...en()
            },
            {
                data: r
            } = await et.post(n, {});
        return r
    }
    async function el(e, t) {
        let a = {
                url: `${ea()}/users/${e}/validate-trusted-friend-link`,
                ...en()
            },
            {
                data: n
            } = await et.post(a, {
                Tokens: t
            });
        return n
    }
    async function es(e, t) {
        let a = {
                url: `${ea()}/users/${e}/add-trusted-friend-from-link`,
                ...en()
            },
            {
                data: n
            } = await et.post(a, {
                Tokens: t
            });
        return n
    }
    async function eo(e) {
        let t = {
                url: `${ea()}/users/${e}/create-trusted-friend-link`,
                ...en()
            },
            {
                data: a
            } = await et.post(t, {});
        return a
    }
    async function eu(e, t) {
        let a = t?.friendRequestToken && Array.isArray(t.friendRequestToken) ? t.friendRequestToken.join(",") : void 0,
            n = {
                url: `${ee.default.apiGatewayUrl}/profile-platform-api/v1/profiles/get`,
                ...en()
            },
            {
                data: r
            } = await et.post(n, {
                profileType: "User",
                profileId: e,
                components: [{
                    component: "TrustedFriendActions",
                    context: a
                }]
            });
        return r.components?.TrustedFriendActions?.action
    }
    async function ed(e) {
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
    async function ec(e, t) {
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
    var em = ((a = {})[a.Invalid = 0] = "Invalid", a[a.PlayerSearch = 1] = "PlayerSearch", a[a.InGame = 2] = "InGame", a[a.UserProfile = 3] = "UserProfile", a[a.QqContactImporter = 4] = "QqContactImporter", a[a.WeChatContactImporter = 5] = "WeChatContactImporter", a[a.QrCode = 6] = "QrCode", a[a.ProfileShare = 7] = "ProfileShare", a[a.PhoneContactImporter = 8] = "PhoneContactImporter", a[a.OffNetworkFriendLink = 9] = "OffNetworkFriendLink", a[a.FriendRecommendations = 10] = "FriendRecommendations", a),
        eg = e.i(735697);
    let ep = {
            [em.QrCode]: {
                iconName: "icon-filled-squares-grid-qr",
                translationKey: F.friendRequestOriginQrCode
            },
            [em.PhoneContactImporter]: {
                iconName: "icon-filled-smartphone-portrait",
                translationKey: F.friendRequestOriginPhoneContactImporter
            },
            [em.PlayerSearch]: {
                iconName: "icon-filled-magnifying-glass",
                translationKey: F.friendRequestOriginPlayerSearch
            }
        },
        eh = {
            mutualFriendCount: 0
        };

    function ef(e) {
        if ("string" == typeof e) {
            let t = Date.parse(e);
            return Number.isFinite(t) ? Math.floor(t / 1e3) : void 0
        }
        if ("object" == typeof e && null !== e && "seconds" in e) {
            let t = e.seconds;
            return "number" == typeof t && t > 0 ? t : void 0
        }
    }
    let eb = e => {
            let {
                userId: t
            } = e, {
                translate: a
            } = (0, x.useTranslation)(), {
                AvatarHeadshot: r,
                useUserNames: l
            } = $(), {
                data: o,
                isSuccess: u,
                isFetching: d
            } = (0, s.useQuery)({
                queryKey: ["multiProfileInsights", t],
                queryFn: () => (0, eg.fetchMultiProfileInsights)(t),
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [c, m] = (0, i.useState)(eh);
            (0, i.useEffect)(() => {
                if (!u) return void m(eh);
                let e = o.userInsights?.find(e => e.targetUser === t || String(e.targetUser) === String(t)),
                    a = e?.profileInsights;
                m(function(e) {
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
                            o = ef(s?.friendsSinceDateTime);
                        o && (t = o);
                        let u = l.accountCreationDateInsight,
                            d = ef(u?.accountCreatedDateTime);
                        d && (a = new Date(1e3 * d).getFullYear());
                        let c = l.friendRequestOriginInsight;
                        c?.friendRequestOriginSource && (r = ep[c.friendRequestOriginSource])
                    }
                    return {
                        mutualFriendCount: i,
                        friendshipStartUnixSeconds: t,
                        accountCreationYear: a,
                        userAgeVerifiedBracketCatalogKey: n,
                        friendRequestOriginDisplay: r
                    }
                }(Array.isArray(a) ? a : []))
            }, [o, u, t]);
            let {
                mutualFriendCount: g,
                friendshipStartUnixSeconds: p,
                accountCreationYear: h,
                userAgeVerifiedBracketCatalogKey: f,
                friendRequestOriginDisplay: b
            } = c, A = l(t), y = (0, i.useMemo)(() => (function(e, t, a) {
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
            })(p, a, F), [p, a]), v = f ?? "", C = v ? a(v) : "", I = C ? `${a(F.ageGroupLabel)} ${C}` : "", S = (0, i.useMemo)(() => [{
                id: "age-group",
                iconName: "icon-filled-shield-check",
                label: I
            }, y ? {
                id: "friendship-duration",
                iconName: "icon-filled-calendar",
                label: y
            } : {
                id: "not-a-friend",
                iconName: "icon-filled-triangle-exclamation",
                label: a(F.notAFriend)
            }, g > 0 ? {
                id: "mutual-friends",
                iconName: "icon-filled-two-people",
                label: a(F.mutualFriends, {
                    numConnections: g
                })
            } : {
                id: "no-mutual-friends",
                iconName: "icon-filled-triangle-exclamation",
                label: a(F.noMutualFriends)
            }, ...b ? [{
                id: "friend-request-origin",
                iconName: b.iconName,
                label: a(b.translationKey)
            }] : [], {
                id: "joined-year",
                iconName: "icon-filled-circle-i",
                label: a(F.joinedInYear, {
                    year: h ?? ""
                })
            }].filter(e => {
                var t;
                return !!(t = e.label) && ("string" != typeof t || t.length > 0)
            }), [h, I, y, b, g, a]);
            return (0, n.jsxs)("div", {
                className: "radius-large bg-shift-100 padding-large flex flex-col gap-large",
                children: [(0, n.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [(0, n.jsxs)("div", {
                        className: "trusted-friend-social-avatar-circle bg-shift-200",
                        children: [(0, n.jsx)(r, {
                            userId: t,
                            className: "trusted-friend-social-avatar-thumb radius-circle"
                        }), (0, n.jsx)("div", {
                            className: "trusted-friend-social-avatar-loading-overlay",
                            "aria-hidden": !0
                        })]
                    }), (0, n.jsxs)("div", {
                        className: "flex flex-col gap-xxsmall min-width-0",
                        children: [(0, n.jsx)("p", {
                            className: "text-heading-small text-overflow-ellipsis margin-none",
                            children: A?.combinedName ?? ""
                        }), (0, n.jsx)("p", {
                            className: "text-body-medium content-default text-overflow-ellipsis margin-none",
                            children: A?.username ?? ""
                        })]
                    })]
                }), S.length && !d ? (0, n.jsx)("ul", {
                    className: "flex flex-row flex-wrap gap-medium justify-start items-center list-none margin-none padding-none",
                    children: S.map(e => {
                        let {
                            id: t,
                            iconName: a,
                            label: r
                        } = e;
                        return (0, n.jsxs)("li", {
                            className: "inline-flex max-width-full flex-row items-center gap-xsmall",
                            children: [(0, n.jsx)(w.Icon, {
                                name: a,
                                size: "XSmall",
                                className: "content-default shrink-0"
                            }), (0, n.jsx)("span", {
                                className: "text-body-medium content-default min-width-0",
                                children: r
                            })]
                        }, t)
                    })
                }) : null]
            })
        },
        eA = e => {
            let {
                open: t,
                onClose: a,
                userId: r,
                linkTokens: l,
                onComplete: s,
                modalVariant: o,
                trustedFriendAction: u,
                setToastMessage: d
            } = e, {
                translate: c
            } = (0, x.useTranslation)(), {
                buttonConfig: m,
                performPrimaryAction: g
            } = function(e) {
                let {
                    userId: t,
                    linkTokens: a,
                    trustedFriendAction: n,
                    onClose: r,
                    setToastMessage: l,
                    onComplete: s
                } = e, {
                    translate: o
                } = (0, x.useTranslation)(), u = (0, H.useQueryClient)(), {
                    startAccessManagementUpsell: d,
                    useUserNames: c
                } = $(), m = c(t), g = (0, i.useMemo)(() => (function(e) {
                    if (!e || !(e in O)) return;
                    let t = J[e];
                    return {
                        primary: t.primary,
                        secondary: t.secondary,
                        handler: t.handler
                    }
                })(n), [n]), p = (0, i.useCallback)(async () => {
                    if (!g) return;
                    let {
                        handler: e
                    } = g, n = m?.username ?? "", i = async () => {
                        await u.invalidateQueries({
                            queryKey: ["trustedFriendStatus", t]
                        }), await u.invalidateQueries({
                            queryKey: I(t, a)
                        })
                    }, c = async () => {
                        if (!a?.length) throw Error("useGetTrustedFriendsModalButtons: linkTokens required for link accept flow");
                        await el(t, a), await es(t, a)
                    }, p = async () => {
                        await ed(eo(t).then(e => {
                            let {
                                link: t
                            } = e;
                            return t
                        })), l(o(F.trustedFriendLinkCopied)), await i(), await s?.(), r(!0)
                    }, h = async () => {
                        l(o(F.trustedFriendRequestSent)), await i(), await s?.(), r(!0)
                    }, f = async () => {
                        l(o(F.acceptedTrustedFriend, {
                            username: n
                        })), await i(), await s?.(), r(!0)
                    }, b = async e => {
                        switch (e) {
                            case M:
                                await s?.(), r(!0);
                                break;
                            case V:
                                await ei(t), await h();
                                break;
                            case X:
                                await er(t), await f();
                                break;
                            case K:
                                await c(), await f();
                                break;
                            case W:
                                r(!1), await ec(d, t), await s?.();
                                break;
                            case Z:
                                r(!1), await c(), await ec(d, t), await s?.();
                                break;
                            case Y:
                                await p()
                        }
                    };
                    try {
                        l(null), await b(e)
                    } catch {
                        l(o(F.genericError))
                    }
                }, [t, a, o, r, m, l, u, s, g, d]);
                return {
                    buttonConfig: g,
                    performPrimaryAction: p
                }
            }({
                userId: r,
                linkTokens: l,
                trustedFriendAction: u,
                onClose: a,
                setToastMessage: d,
                onComplete: s
            }), p = (0, i.useCallback)(e => {
                e || a(!1)
            }, [a]), h = (0, i.useMemo)(() => q[o], [o]), f = (0, i.useCallback)(() => {
                m?.primary.isDisabled || g().catch(() => void 0)
            }, [m, g]);
            return (0, n.jsx)(v.Dialog, {
                open: t,
                onOpenChange: p,
                size: "Medium",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: "Close",
                children: (0, n.jsxs)(v.DialogContent, {
                    children: [(0, n.jsxs)(v.DialogBody, {
                        className: "flex flex-col gap-medium",
                        children: [(0, n.jsx)(v.DialogTitle, {
                            className: "text-heading-small margin-none",
                            children: c(h.title)
                        }), (0, n.jsxs)("div", {
                            className: "text-body-medium content-default flex flex-col gap-xsmall",
                            children: [c(h.description), (0, n.jsx)("a", {
                                href: "https://help.roblox.com/hc/articles/37725513985812",
                                target: "_blank",
                                rel: "noreferrer",
                                className: "trusted-friends-modal-learn-more-link text-body-medium content-default",
                                children: c(F.learnMore)
                            })]
                        }), (0, n.jsx)(eb, {
                            userId: r
                        })]
                    }), (0, n.jsx)(v.DialogFooter, {
                        className: "flex flex-col gap-small",
                        children: (0, n.jsxs)("div", {
                            className: "flex width-full min-width-0 flex-row gap-small items-center",
                            children: [(0, n.jsx)(y.Button, {
                                variant: "Emphasis",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                isDisabled: m?.primary.isDisabled === !0,
                                onClick: f,
                                children: (0, n.jsxs)("span", {
                                    className: "flex width-full min-width-0 flex-row items-center justify-center gap-small",
                                    children: [m?.primary.showVpcIcon ? (0, n.jsx)(w.Icon, {
                                        name: "icon-regular-lock-closed",
                                        size: "Medium",
                                        className: "flex shrink-0 items-center justify-center",
                                        "aria-hidden": !0
                                    }) : null, (0, n.jsx)("span", {
                                        className: "min-width-0",
                                        children: c(m?.primary.textKey ?? "")
                                    })]
                                })
                            }), m?.secondary ? (0, n.jsx)(y.Button, {
                                variant: "Standard",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                onClick: () => {
                                    a(!1)
                                },
                                children: c(m.secondary.textKey)
                            }) : null]
                        })
                    })]
                })
            })
        },
        ey = e => {
            let {
                open: t,
                onClose: a,
                userId: r,
                linkTokens: l,
                onComplete: o
            } = e, {
                translate: u
            } = (0, x.useTranslation)(), {
                startAccessManagementUpsell: d
            } = $(), {
                data: c,
                isFetched: m,
                refetch: g
            } = (0, s.useQuery)({
                queryKey: I(r, l),
                queryFn: () => eu(r, {
                    friendRequestToken: l
                }),
                enabled: t,
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [p, h] = (0, i.useState)(null), f = (0, i.useCallback)(() => {
                h(null)
            }, []), b = (0, i.useMemo)(() => t && m ? c && c in O ? O[c] : "invalid" : "pending", [t, m, c]), A = (0, i.useCallback)(async () => {
                try {
                    await d({
                        featureName: "TriggerAgeCheckUpsellIncludingVPC",
                        namespace: "core_content/CoreContent",
                        isAsyncCall: !1,
                        usePrologue: !0,
                        featureSpecificData: {
                            context: "trusted-friends-modal"
                        }
                    }) ? g().catch(() => void 0) : a(!1)
                } catch {
                    a(!1)
                }
            }, [a, g, d]);
            (0, i.useEffect)(() => {
                if ("pending" !== b) {
                    if ("UnlockTrustedFriendByFAE" === c) return void A().catch(() => void 0);
                    "invalid" === b && (h(u(F.genericError)), a(!1))
                }
            }, [b, c, u, a, A]);
            let y = !(!t || "pending" === b || "invalid" === b);
            return (0, n.jsxs)(i.default.Fragment, {
                children: [p ? (0, n.jsx)(C.Snackbar, {
                    title: p,
                    onClose: f,
                    shouldAutoDismiss: !0
                }) : null, y && (0, n.jsx)(eA, {
                    open: t,
                    onClose: a,
                    userId: r,
                    linkTokens: l,
                    onComplete: o,
                    modalVariant: b,
                    trustedFriendAction: c,
                    setToastMessage: h
                })]
            })
        };
    var ev = e.i(266712),
        ew = e.i(44170),
        eC = e.i(145420),
        ex = e.i(175067),
        eI = e.i(460987),
        eS = e.i(100266),
        eE = e.i(355448),
        eP = e.i(341332),
        eT = e.i(778579),
        eB = e.i(817396),
        eN = e.i(82927),
        ek = e.i(126392);
    let eL = {
            subscribe: (e, t, a) => {
                let n, r = !0;
                return (0, h.getRealtimeClient)().then(i => {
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
            subscribeToConnectionEvents: (e, t, a, n) => (0, h.getRealtimeClient)().then(r => {
                if (null == r) return Promise.reject(Error("The realtime client did not load"));
                r.SubscribeToConnectionEvents(e, t, a, n)
            })
        },
        eR = {
            avatarHeadshot: "AvatarHeadShot",
            gameIcon: "GameIcon",
            groupIcon: "GroupIcon",
            assetThumbnail: "Asset",
            bundleThumbnail: "BundleThumbnail",
            gamePassIcon: "GamePass"
        },
        ej = ["names.combinedName", "names.username"],
        eF = {
            startAccessManagementUpsell: e => (0, ev.startAccessManagementUpsell)(e),
            AvatarHeadshot: e => {
                let {
                    userId: t,
                    className: a
                } = e;
                return (0, n.jsx)(m.Thumbnail2d, {
                    type: "AvatarHeadShot",
                    size: "48x48",
                    format: "webp",
                    targetId: t,
                    containerClassName: a,
                    includeProfileFrame: !0
                })
            },
            useUserNames: e => (0, eS.useUserProfiles)([e], ej).data[e]?.names ?? void 0
        },
        eD = (e, t) => u.postUntyped(c.Url.parse(e).getOrThrow(), t, {
            credentials: "include"
        }).getOrThrow().then(e => ({
            data: e
        })),
        e_ = (e, t) => u.get(c.Url.parse(`${ee.default.gamesApi}${e}`).getOrThrow(), t, {
            credentials: "include"
        }),
        eU = e => {
            let t = (0, ex.getGameLauncher)();
            return null != t && (t.joinMultiplayerGame((0, eI.withJoinAttemptId)({
                placeId: e,
                isPlayTogetherGame: !1
            })), !0)
        },
        {
            navigateToDeepLink: eG
        } = (0, eE.createDeepLinkNavigator)({
            getDeviceMeta: () => (0, eP.getDeviceMeta)(),
            get navigateToHybridFeature() {
                let e = window.Roblox?.Hybrid?.Navigation;
                return e ? t => {
                    e.navigateToFeature(t, () => !0)
                } : void 0
            },
            sendEvent: (e, t, a) => {
                (0, eT.sendEventWithTarget)(e, t, a)
            },
            fireCounter: e => {
                (0, eC.fireEvent)(e)
            },
            resolveShareLinks: (e, t) => eD(`${ee.default.shareLinksApi}/v1/resolve-link`, {
                linkId: e,
                linkType: t
            }),
            resolveShareLinksV2: e => eD(`${ee.default.shareLinksApiV2}/v2/resolve`, {
                linkId: e
            }),
            getPlaceIdFromUniverseId: e => e_(`/v1/games?universeIds[]=${e}`, o.object({
                data: o.array(o.object({
                    rootPlaceId: o.optional(o.number())
                }))
            })).andThen(t => {
                let {
                    data: a
                } = t, n = a[0]?.rootPlaceId;
                return n ? (0, f.ok)(n) : (0, f.err)(Error(`Root place ID not found for universe ID: ${e}`))
            }).getOrThrow(),
            getUniverseIdFromPlaceId: e => e_(`/v1/games/multiget-place-details?placeIds=${String((0,b.parseInt)(e))}`, o.array(o.object({
                universeId: o.optional(o.number())
            }))).andThen(t => {
                let a = t[0]?.universeId;
                return a ? (0, f.ok)(a) : (0, f.err)(Error(`Universe ID not found for place ID: ${e}`))
            }).getOrThrow(),
            launchGame: function() {
                let e;
                for (var t = arguments.length, a = Array(t), n = 0; n < t; n++) a[n] = arguments[n];
                let [r, i] = a, l = (0, ex.getGameLauncher)();
                if (null == l) return;
                let s = (0, A.generateRandomUuid)(),
                    o = i.gamePlayIntentEventCtx,
                    u = {
                        ...i.properties,
                        joinAttemptId: s
                    },
                    {
                        rootPlaceId: d,
                        placeId: c,
                        gameInstanceId: m,
                        playerId: g,
                        joinData: p,
                        privateServerLinkCode: h,
                        referredByPlayerId: f
                    } = r;
                if (null == c) return;
                let b = (e, t) => {
                    (0, eT.sendEventWithTarget)(i.eventName, i.ctx, {
                        ...u,
                        ...e
                    }), (0, eT.sendGamePlayEvent)(o, t, void 0, s)
                };
                return c === d && m ? (b({
                    gameInstanceId: m
                }, d), e = l.joinGameInstance((0, eI.withJoinAttemptId)({
                    placeId: c,
                    gameId: m,
                    isPlayTogetherGame: !0,
                    referredByPlayerId: f
                }, s, o))) : d && g ? (b({
                    playerId: g
                }, d), e = l.followPlayerIntoGame((0, eI.withJoinAttemptId)({
                    userId: g
                }, s, o))) : h ? (b({}, c), e = l.joinPrivateGame((0, eI.withJoinAttemptId)({
                    placeId: c,
                    accessCode: null,
                    linkCode: h
                }, s, o))) : (b({}, c), e = l.joinMultiplayerGame((0, eI.withJoinAttemptId)({
                    placeId: c,
                    launchData: p?.launchData,
                    eventId: p?.eventId,
                    isPlayTogetherGame: !1,
                    referredByPlayerId: f
                }, s, o))), e
            },
            joinMultiplayerGame: eU,
            startGameWithDeepLinkUrl: (e, t) => {
                let a = (0, ex.getGameLauncher)();
                return null != a && (a.startGameWithDeepLinkUrl(e, t), !0)
            },
            startDeepLinkFlow: e => {
                let t = (0, ex.getGameLauncher)();
                return null != t && (t.startDeepLinkFlow(e), !0)
            },
            openStudio: e => {
                let {
                    placeId: t,
                    universeId: a,
                    startTeamTest: n,
                    instanceId: r,
                    annotationId: i
                } = e, l = (0, ex.getGameLauncher)();
                return !!t && !!a && null != l && (l.editGameInStudio({
                    placeId: t,
                    universeId: a,
                    startTeamTest: n,
                    instanceId: r,
                    annotationId: i
                }), !0)
            },
            startAccessManagementUpsell: e => (0, ev.startAccessManagementUpsell)(e),
            startChat: e => {
                (0, eP.getDeviceMeta)().isInApp ? window.location.href = `roblox://navigation/chat?userId=${e}&entryPoint=AppShellWebView` : document.dispatchEvent(new CustomEvent("Roblox.Chat.StartChat", {
                    detail: {
                        userId: (0, b.parseInt)(e)
                    }
                })), (0, eT.sendEventWithTarget)("startChatByUser", "click", {
                    userId: e
                })
            },
            getQueryParam: e => (0, eN.getQueryParam)(e),
            getHelpDeskUrl: (e, t) => (0, eB.getHelpDeskUrl)(e, t)
        }),
        eO = e => u.getUntyped((0, g.getPageBaseUrls)().apiGateway.withPath(`/guac-v2/v1/bundles/${e}`), {
            credentials: "include"
        }).getOrThrow(),
        eM = {
            Thumbnail: e => {
                let {
                    type: t,
                    targetId: a,
                    containerClass: r,
                    includeProfileFrame: i
                } = e;
                return (0, n.jsx)(m.Thumbnail2d, {
                    type: eR[t],
                    size: "150x150",
                    format: "webp",
                    targetId: a,
                    containerClassName: r,
                    includeProfileFrame: i
                })
            },
            getLocale: () => (0, p.getLocale)(),
            formatFullDate: e => {
                let t = (0, p.getLocale)(),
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
                return null == (0, ex.getGameLauncher)() ? null : eU
            },
            parseDeepLink: e => (0, eE.parseDeepLink)(e),
            navigateToDeepLink: e => eG(e),
            getReportAbuseConfig: () => eO("report-abuse-ui"),
            callGuacBehaviour: eO,
            getDeviceMeta: () => (0, eP.getDeviceMeta)(),
            getCurrentUserId: () => String((0, ek.getCurrentUser)()?.id ?? null ?? ""),
            hashStringWithSha256: e => (0, ew.hashStringWithSha256)(e),
            TrustedFriendsModal: e => {
                let {
                    userId: t,
                    linkTokens: a,
                    onClose: r
                } = e;
                return (0, n.jsx)(z.Provider, {
                    value: eF,
                    children: (0, n.jsx)(ey, {
                        open: !0,
                        userId: t,
                        linkTokens: a,
                        onClose: r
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
    var eV = e.i(981498),
        eX = e.i(423517),
        eK = e.i(257771),
        eW = e.i(270784),
        eZ = e.i(889375);
    let eQ = "Website.Navigation",
        eY = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                experimentName: o.optional(o.string())
            }))
        }),
        eJ = !1,
        eq = async () => {
            if (!eJ) {
                eJ = !0;
                try {
                    let e = await u.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                        layers: {
                            [eQ]: {}
                        }
                    }, eY, {
                        credentials: "include"
                    }).getOrThrow();
                    if (!e.layers[eQ]?.experimentName) return;
                    let t = (0, ek.getCurrentUser)()?.id;
                    (0, eZ.sendEvent)(eX.EXPOSED_EVENT_NAME, eX.EXPERIMENTATION_TARGET_NAME, (0, eK.buildLayerExposureEvent)(e, eQ, null == t ? 0 : (0, ek.userIdToNumber)(t), (0, eW.getBrowserTrackerId)() || "0"))
                } catch {
                    eJ = !1
                }
            }
        }, eH = "Website.DownloadFunnel", ez = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                experimentName: o.optional(o.string())
            }))
        }), e$ = !1, e0 = async () => {
            if (e$) return;
            e$ = !0;
            let e = await u.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [eH]: {}
                }
            }, ez, {
                credentials: "include"
            });
            if (e.isErr()) {
                e$ = !1;
                return
            }
            if (!e.value.layers[eH]?.experimentName) return;
            let t = (0, ek.getCurrentUser)()?.id;
            (0, eZ.sendEvent)(eX.EXPOSED_EVENT_NAME, eX.EXPERIMENTATION_TARGET_NAME, (0, eK.buildLayerExposureEvent)(e.value, eH, null == t ? 0 : (0, ek.userIdToNumber)(t), (0, eW.getBrowserTrackerId)() || "0"))
        }, e1 = "Website.TopSearchResultsPage.Exposure", e8 = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                parameters: o.nullish(o.record(o.string(), o.unknown()))
            }))
        }), e3 = !1, e2 = async () => {
            if (e3) return;
            e3 = !0;
            let e = await u.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [e1]: {}
                }
            }, e8, {
                credentials: "include"
            });
            if (e.isErr()) {
                e3 = !1;
                return
            }
            let t = e.value.layers[e1]?.parameters;
            if (null == t || !("shouldShowTopResults" in t)) return;
            let a = (0, ek.getCurrentUser)()?.id;
            (0, eZ.sendEvent)(eX.EXPOSED_EVENT_NAME, eX.EXPERIMENTATION_TARGET_NAME, (0, eK.buildLayerExposureEvent)(e.value, e1, null == a ? 0 : (0, ek.userIdToNumber)(a), (0, eW.getBrowserTrackerId)() || "0"))
        }, e5 = o.object({
            plusIdentityBadgeEnabled: o.optional(o.boolean())
        }), e9 = {
            queryKey: ["guac/web-plus-identity-badge"],
            queryFn: () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/web-plus-identity-badge"), e5, {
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
    var e4 = e.i(115718);
    let e7 = (0, r.default)(() => e.A(957562).then(e => ((0, eV.trackAppShellCounter)("NavLoad", {
            outcome: "loaded"
        }), e), e => {
            throw (0, eV.trackAppShellCounter)("NavLoad", {
                outcome: "failed"
            }), e
        }), {
            loadableGenerated: {
                modules: [379068]
            },
            loading: () => (0, n.jsx)("div", {
                className: "nav-header-offset",
                "aria-hidden": "true"
            })
        }),
        e6 = o.object({
            isVNGComplianceEnabled: o.optional(o.boolean())
        }),
        te = () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/intl-auth-compliance"), e6, {
            credentials: "include"
        }).getOrThrow(),
        tt = o.object({
            notificationsCanAccessStream: o.optional(o.boolean())
        }),
        ta = () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/navigation-header-ui"), tt, {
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
        tn = o.object({
            count: o.number()
        }),
        tr = (e, t) => u.get(c.Url.parse(`https://${e}.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(t), tn, {
            credentials: "include"
        }).map(e => {
            let {
                count: t
            } = e;
            return t
        }).getOrThrow(),
        ti = () => tr("friends", "/v1/user/friend-requests/count"),
        tl = () => tr("privatemessages", "/v1/messages/unread/count"),
        ts = () => tr("trades", "/v1/trades/inbound/count"),
        to = e => u.get(c.Url.parse(`https://economy.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}/currency`), o.object({
            robux: o.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        tu = ["control", "hideCreditAndRobux", "showCreditAndRobux"],
        td = o.object({
            creditDisplayConfig: o.nullable(o.string()),
            creditBalance: o.nullable(o.number()),
            currencyCode: o.nullable(o.string())
        }),
        tc = () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/credit-balance/v1/get-credit-balance-for-navigation"), td, {
            credentials: "include"
        }).map(e => {
            let {
                creditDisplayConfig: t,
                ...a
            } = e;
            return {
                ...a,
                creditDisplayConfig: tu.find(e => e === t) ?? null
            }
        }).getOrThrow(),
        tm = () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/robuxbadge/v1/robuxbadge"), o.object({
            is_virtual_item_available: o.boolean(),
            active_virtual_item_start_time_seconds_utc: o.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        tg = () => u.postUntyped((0, g.getPageBaseUrls)().authApi.withPath("/v2/logout"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(),
        tp = "Accounts.AccountSwitcher",
        th = "Website.LogoutUpsell",
        tf = o.object({
            layers: o.object({
                [tp]: o.object({
                    parameters: o.object({
                        isAccountSwitcherEnabled: o.optional(o.unknown())
                    })
                })
            })
        }),
        tb = o.object({
            layers: o.object({
                [th]: o.object({
                    parameters: o.object({
                        IsPromptsServiceEnabled: o.optional(o.unknown())
                    })
                })
            })
        }),
        tA = () => t ??= u.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [tp]: {}
            }
        }, tf, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[tp].parameters.isAccountSwitcherEnabled
        }).getOrDefault(!1),
        ty = () => u.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [th]: {}
            }
        }, tb, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[th].parameters.IsPromptsServiceEnabled
        }).getOrDefault(!1),
        tv = o.object({
            IsEmailUpsellAtLogoutEnabled: o.optional(o.boolean())
        }),
        tw = o.object({
            emailAddress: o.optional(o.nullable(o.string()))
        }),
        tC = async () => {
            let e = await u.get((0, g.getPageBaseUrls)().authApi.withPath("/v2/metadata"), tv, {
                credentials: "include"
            }).getOrNull();
            if (e?.IsEmailUpsellAtLogoutEnabled !== !0) return !1;
            let t = await u.get(c.Url.parse(`https://accountsettings.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath("/v1/email"), tw, {
                credentials: "include"
            }).getOrNull();
            return null != t && !t.emailAddress
        }, tx = e => c.Url.parse(`https://notifications.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(e), tI = () => u.get(tx("/v2/stream-notifications/unread-count"), o.object({
            unreadNotifications: o.number()
        }), {
            credentials: "include"
        }).map(e => {
            let {
                unreadNotifications: t
            } = e;
            return t
        }).getOrThrow(), tS = () => u.postUntyped(tx("/v2/stream-notifications/clear-unread"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(), tE = (e, t) => {
            let a, n = !0,
                r = () => {
                    t()
                };
            return (0, h.getRealtimeClient)().then(t => {
                n && null != t && (t.Subscribe(e, r), a = () => {
                    t.Unsubscribe(e, r)
                })
            }), () => {
                n = !1, a?.()
            }
        }, tP = o.object({
            displayName: o.string(),
            hasVerifiedBadge: o.boolean()
        }), tT = e => (0, s.useQuery)({
            queryKey: ["navigation-user", e],
            queryFn: () => u.get(c.Url.parse(`https://users.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}`), tP, {
                credentials: "include"
            }).getOrThrow(),
            enabled: null != e,
            staleTime: 1 / 0
        }).data, tB = e => tT(e.id)?.displayName ?? e.displayName ?? "", tN = e => tT(e.id)?.hasVerifiedBadge ?? e.hasVerifiedBadge, tk = o.object({
            access: o.string()
        }), tL = o.object({
            eligibility: o.union([o.string(), o.number()])
        }), tR = new Map([
            ["Invalid", "Invalid"],
            ["Eligible", "Eligible"],
            ["Ineligible", "Ineligible"],
            [0, "Invalid"],
            [1, "Eligible"],
            [2, "Ineligible"]
        ]), tj = o.object({
            referrals: o.array(o.object({
                senderUserId: o.union([o.number(), o.string()])
            }))
        }), tF = o.object({
            prefix: o.string(),
            algorithmName: o.string(),
            entries: o.array(o.object({
                type: o.union([o.literal(0), o.literal(1), o.literal(2)]),
                score: o.number(),
                universeId: o.number(),
                canonicalTitle: o.nullable(o.string()),
                thumbnailUrl: o.nullable(o.string()),
                searchQuery: o.string(),
                trendingSearchStartDateTime: o.nullable(o.string())
            }))
        }), tD = o.object({
            Args: o.object({
                Prefix: o.string(),
                Limit: o.number(),
                Algo: o.nullable(o.string())
            }),
            Data: o.array(o.object({
                Query: o.string(),
                Score: o.number()
            }))
        }), t_ = new AbortController, tU = () => (t_.abort(), (t_ = new AbortController).signal), tG = e => u.get((0, g.getPageBaseUrls)().apiGateway.withPath(`/games-autocomplete/v1/get-suggestion/${encodeURIComponent(e.toLowerCase())}`), tF, {
            credentials: "include",
            signal: tU()
        }).getOrThrow(), tO = (e, t, a, n, r) => {
            var i;
            let l, s;
            return u.get((r ? (0, g.getPageBaseUrls)().apiGateway : (0, g.getPageBaseUrls)().apiGatewayCdn).withPath("/autocomplete-avatar/v2/suggest").withSearchParams({
                prefix: e.toLowerCase(),
                limit: String(a),
                lang: t,
                q: n
            }), tD, {
                credentials: "include",
                signal: (i = tU(), l = new AbortController, s = setTimeout(() => {
                    l.abort(new DOMException("The request timed out.", "TimeoutError"))
                }, 5e3), i.addEventListener("abort", () => {
                    clearTimeout(s), l.abort(i.reason)
                }, {
                    once: !0
                }), l.signal)
            }).getOrThrow()
        }, tM = e => e instanceof d.AbortError && "Abort" === e.cause.code, tV = e => {
            let {
                universeId: t,
                onLoad: a
            } = e;
            return (0, n.jsx)(m.Thumbnail2d, {
                targetId: t,
                type: "GameIcon",
                size: "150x150",
                format: "jpeg",
                containerClassName: "thumbnail-icon",
                onLoad: a
            })
        }, tX = e => {
            let {
                userId: t,
                altName: a,
                containerClass: r
            } = e;
            return (0, n.jsx)(m.Thumbnail2d, {
                targetId: t,
                type: "AvatarHeadShot",
                altName: a,
                containerClassName: r,
                includeProfileFrame: !0
            })
        }, tK = () => {
            let {
                data: e = !1
            } = (0, s.useQuery)(e9);
            return e
        };
    e.s(["default", 0, function(e) {
        let {
            user: t,
            location: a,
            isPlusMember: r,
            ageBadgeControl: o,
            showUncheckedBadge: d,
            pageName: c,
            isReferralRolloutEnabled: m,
            isTopNavDownloadEnabled: h,
            isTopSearchResultsEnabled: f,
            serverHints: b
        } = e;
        return (0, n.jsx)(e7, {
            user: t,
            location: a,
            serverHints: b,
            ageBadgeControl: o,
            showUncheckedBadge: d,
            getIntAuthCompliancePolicy: te,
            getNavigationHeaderBehavior: ta,
            getFriendRequestCount: ti,
            getMessageUnreadCount: tl,
            logLeftNavExposure: eq,
            logTopNavDownloadExposure: e0,
            getTradeInboundCount: ts,
            getUserCurrency: to,
            getCreditBalanceForNavigation: tc,
            getRobuxBadge: tm,
            isTopNavDownloadEnabled: () => h,
            getIsTopSearchResultsEnabled: () => f,
            logTopSearchResultsExposure: e2,
            logout: tg,
            getAccountSwitcherEnabled: tA,
            getLogoutPromptsServiceEnabled: ty,
            shouldShowLegacyEmailUpsell: tC,
            getNotificationUnreadCount: tI,
            clearNotificationUnread: tS,
            subscribeRealTime: tE,
            AvatarHeadshot: tX,
            useLiveUserNameForDisplay: tB,
            useHasVerifiedBadge: tN,
            useStreamedValue: i.use,
            useIsPlusBadgeEnabled: tK,
            isReferralRolloutEnabled: m,
            usePlusStatus: e => ((e, t, a, n) => {
                let r = e && !t,
                    {
                        data: i,
                        isPending: l
                    } = (0, s.useQuery)({
                        queryKey: ["plus-referrals", "viewer-subscription"],
                        enabled: r,
                        queryFn: () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/access-management/v1/upsell-feature-access").withSearchParams({
                            featureName: "IsRobloxPlusSubscribed",
                            namespace: "subscriptions/PlusSubscription"
                        }), tk, {
                            credentials: "include"
                        }).map(e => {
                            let {
                                access: t
                            } = e;
                            return "Granted" === t
                        }).getOrThrow(),
                        staleTime: 1 / 0
                    }),
                    o = t || !0 === i,
                    d = r && l,
                    {
                        data: c
                    } = (0, s.useQuery)({
                        queryKey: ["plus-referrals", "sender-eligibility"],
                        enabled: a && o,
                        queryFn: async () => {
                            let e = await n;
                            return null != e ? tR.get(e) : u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/subscriptions/v2/referral-eligibility"), tL, {
                                credentials: "include"
                            }).map(e => {
                                let {
                                    eligibility: t
                                } = e;
                                return tR.get(t)
                            }).getOrThrow()
                        },
                        staleTime: 1 / 0
                    }),
                    {
                        data: m
                    } = (0, s.useQuery)({
                        queryKey: ["plus-referrals", "pending-referrer"],
                        enabled: a && e && !d && !o,
                        queryFn: () => u.get((0, g.getPageBaseUrls)().apiGateway.withPath("/subscriptions/v2/referrals").withSearchParams({
                            Status: "1",
                            PageSize: "5"
                        }), tj, {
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
                    isPlusSubscriber: o,
                    isPlusStatusLoading: d,
                    senderEligibility: c,
                    pendingReferrerId: m ?? void 0
                }
            })(null != t, r, e, b.plusReferralEligibilityStream),
            getGamesAutocompleteSuggestions: tG,
            getAvatarAutocompleteSuggestions: tO,
            isSearchRequestCancelled: tM,
            getInternalPageName: () => c,
            getLocale: p.getLocale,
            GameIconThumbnail: tV,
            notificationStreamTransport: eL,
            notificationStreamHost: eM,
            captureNotificationStreamError: (e, t) => {
                (0, l.captureException)(e, t)
            },
            searchLanding: e4.searchLandingCapability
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
            let u = Object.entries(o).filter(e => {
                let [, t] = e;
                return r < t
            });
            u.length > 100 && (u = u.sort((e, t) => e[1] - t[1]).slice(-100));
            let d = {
                gpcVersion: t,
                nextSync: Object.fromEntries(u)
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
        u = e.i(175067),
        d = e.i(245837),
        c = e.i(621899),
        m = e.i(333982),
        g = e.i(655241),
        p = e.i(928884);
    e.i(545819), e.i(682259), e.i(645020);
    let h = new Set,
        f = {
            onOutcome: () => void 0,
            onClick: () => void 0
        },
        b = f,
        A = e => {
            b = e ?? f
        },
        y = e => t => {
            try {
                e(b, t)
            } catch {}
        };
    y((e, t) => {
        e.onOutcome(t)
    }), y((e, t) => {
        e.onClick(t)
    });
    let v = null,
        w = (e, t) => {
            try {
                let a;
                if (null == i.window) return;
                let n = (0, l.getGuestId)(),
                    r = (0, l.getSessionId)();
                (v ??= new c.Tracker(new c.Configuration({
                    baseUrl: `https://ecsv2.${d.default.domain}/www`
                }))).sendEventViaFetch({
                    target: "www",
                    localTime: new Date,
                    eventType: e,
                    context: "installStatus",
                    ...!1 === n ? {} : {
                        guestId: n
                    },
                    ...!1 === r ? {} : {
                        sessionId: r
                    },
                    additionalProperties: (a = (0, l.getBrowserTrackerId)(), !1 === a ? t : {
                        ...t,
                        btid: a
                    })
                }).catch(() => void 0)
            } catch {}
        },
        C = e => {
            let {
                generation: t,
                joinAttemptId: a
            } = e;
            return {
                ...null == t ? {} : {
                    generation: t
                },
                ...null == a ? {} : {
                    joinAttemptId: a
                }
            }
        },
        x = null;
    var I = e.i(519003),
        S = e.i(981498),
        E = e.i(57099);
    let P = e => {
        let t, a = (t = i.window, t?.Roblox?.Hybrid?.Game),
            n = a?.launchGame;
        return null == n ? null : new Promise(t => {
            n.call(a, e, () => {
                t()
            })
        })
    };
    e.i(350223);
    var T = e.i(874296);
    e.i(723941), T.object({
        RobloxLocale: T.nullable(T.string()),
        GameLocale: T.nullable(T.string()),
        IsDuarAutoOptInEnabled: T.boolean(),
        IsDuarOptOutDisabled: T.boolean()
    });
    let B = (0, n.default)(() => e.A(593401), {
            loadableGenerated: {
                modules: [518661]
            },
            ssr: !1
        }),
        N = (0, n.default)(() => e.A(715216), {
            loadableGenerated: {
                modules: [142742]
            },
            ssr: !1
        }),
        k = (0, n.default)(() => e.A(932954), {
            loadableGenerated: {
                modules: [233080]
            },
            ssr: !1
        }),
        L = e => (0, I.getPageBaseUrls)().wwwRoblox.withPath(e).toString();
    e.s(["default", 0, function(e) {
        let {
            settings: n,
            userId: d,
            osName: c,
            isInApp: f
        } = e, [b, y] = (0, a.useState)(null), [v, I] = (0, a.useState)(!1), [T, R] = (0, a.useState)(!1), j = (0, a.useRef)(null), F = (0, a.useRef)(null);
        (0, a.useEffect)(() => {
            var e;
            let t, a, r, i, o = (x?.(), t = (0, g.createAppShellTracker)(p.observabilityRegistry, (0, m.createFireTelemetryCounter)(p.observabilityRegistry.featureName), "nextjs"), A(a = {
                    onClick: e => {
                        let a;
                        w("installPredictionAtClick", {
                            ...{
                                state: (a = e.prediction).state,
                                ...null == a.updatedAt ? {} : {
                                    ageSeconds: Math.max(0, Math.floor(Date.now() / 1e3) - a.updatedAt)
                                }
                            },
                            routed: e.routed,
                            surface: e.surface,
                            launchType: e.launchType,
                            ...C(e)
                        }), "startGame" === e.launchType && t("InstallPrediction", {
                            state: e.prediction.state
                        })
                    },
                    onOutcome: e => {
                        w("appLaunchOutcome", {
                            outcome: e.outcome,
                            ...null == e.noLabelReason ? {} : {
                                reason: e.noLabelReason
                            },
                            ...null == e.firstStatus ? {} : {
                                firstStatus: e.firstStatus
                            },
                            ...null == e.msToStatus ? {} : {
                                msToStatus: e.msToStatus
                            },
                            ...null == e.predictionAtClick ? {} : {
                                predictionAtClick: e.predictionAtClick
                            },
                            ...C(e)
                        }), t("InstallObservation", {
                            outcome: e.outcome,
                            reason: e.noLabelReason ?? "none"
                        })
                    },
                    onWritten: e => {
                        t("InstallWrite", {
                            to: e.to
                        }), e.from !== e.to && w("installPredictionChanged", {
                            from: e.from,
                            to: e.to,
                            cause: e.cause,
                            persisted: e.persisted,
                            ...C(e)
                        })
                    }
                }), e = a.onWritten, h.add(e), r = () => {
                    h.delete(e)
                }, x = i = () => {
                    x === i && (x = null, r(), A(null))
                }, i),
                b = {
                    placeLauncherUrl: L("/Game/PlaceLauncher.ashx"),
                    robloxLocale: n.RobloxLocale ?? "",
                    gameLocale: n.GameLocale ?? "",
                    isDuarAutoOptInEnabled: n.IsDuarAutoOptInEnabled,
                    isDuarOptOutDisabled: n.IsDuarOptOutDisabled
                },
                v = (0, s.createGameLauncher)({
                    getConfig: () => b,
                    getBrowserTrackerId: l.getBrowserTrackerId,
                    isAuthenticated: () => null != d,
                    getUserId: () => d,
                    onEvent: (e, t) => {
                        "startClientAttempted" === e && (0, S.trackAppShellCounter)("GameLaunch", {
                            outcome: "attempted"
                        }), (0, E.logGameLaunchEvent)(c, e, t)
                    },
                    onLaunchStarted: (e, t) => {
                        y({
                            params: e,
                            launch: t
                        })
                    },
                    onLaunchSucceeded: () => {
                        (0, S.trackAppShellCounter)("GameLaunch", {
                            outcome: "succeeded"
                        })
                    },
                    onLaunchFailed: e => {
                        (0, S.trackAppShellCounter)("GameLaunch", {
                            outcome: "failed"
                        }), console.error(e), I(!0)
                    },
                    onGuestLaunch: () => {
                        R(!0)
                    },
                    ...f ? {
                        launchInApp: P
                    } : {}
                });
            return j.current = v, (0, u.setGameLauncher)(v), () => {
                j.current = null, (0, u.setGameLauncher)(null), o()
            }
        }, [n, d, c, f]);
        let D = async e => {
            null != e.placeId && i.window?.localStorage.removeItem("ref_info"), j.current?.beginInstall(e);
            let t = F.current;
            if (null == t || null == i.window) return;
            if ("launchMode" in e && (0, o.isStudioLaunchMode)(e.launchMode)) {
                t.src = L("/download/studio"), y(null);
                return
            }
            t.referrerPolicy = "no-referrer";
            let a = i.window.location.href;
            t.src = `${L("/download/client")}${await (0,r.getInstallerDeeplinkQueryParams)(a)}`
        };
        return (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("iframe", {
                ref: F,
                hidden: !0,
                title: "Roblox installer"
            }), null == b ? null : (0, t.jsx)(B, {
                download: () => D(b.params),
                launchGame: b.launch,
                unmount: () => {
                    y(null)
                }
            }), v ? (0, t.jsx)(N, {
                unmount: () => {
                    I(!1)
                }
            }) : null, T ? (0, t.jsx)(k, {
                unmount: () => {
                    R(!1)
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
        u = e.i(84523),
        d = e.i(288014);
    let c = (0, o.fileDesc)("ChtldmVudC91c2VyX2V2ZW50X2Jhc2UucHJvdG8SBWV2ZW50It4HCg1Vc2VyRXZlbnRCYXNlEiUKB3VzZXJfaWQYASABKANCD5K+kgED4D4Bmr6SAQIIAUgAiAEBEiYKCHVzZXJfa2V5GAIgASgJQg+SvpIBA6g/AZq+kgECGAFIAYgBARIgCgljbGllbnRfaXAYAyABKAlCCJK+kgED6D4BSAKIAQESIQoKdXNlcl9hZ2VudBgEIAEoCUIIkr6SAQOgPwFIA4gBARInChBwbGF0Zm9ybV90eXBlX2lkGAUgASgDQgiSvpIBA+A/AUgEiAEBEikKEmJyb3dzZXJfdHJhY2tlcl9pZBgGIAEoA0IIkr6SAQPQPgFIBYgBARIoChFpc190cnVzdGVkX3NvdXJjZRgHIAEoCEIIkr6SAQOwPwFIBogBARIiCgt1c2VyX29yaWdpbhgIIAEoCUIIkr6SAQPYPwFIB4gBARIdCgZ0YXJnZXQYCSABKAlCCJK+kgEDiH0BSAiIAQESIQoKZXZlbnRfdHlwZRgKIAEoCUIIkr6SAQOQfQFICYgBARIfCghhcHBfbmFtZRgLIAEoCUIIkr6SAQO4PwFICogBARIxChtpbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHMYDCABKANCB4q+kgECCAFIC4gBARJEChFldmVudF9zdHJlYW1fdGFncxgNIAMoCzIpLmV2ZW50LlVzZXJFdmVudEJhc2UuRXZlbnRTdHJlYW1UYWdzRW50cnkSJgoPYXV0aF9zZXNzaW9uX2lkGA4gASgJQgiSvpIBA8A/AUgMiAEBEicKEGh0dHBfZmluZ2VycHJpbnQYDyABKAlCCJK+kgEDyD8BSA2IAQESJgoPdGxzX2ZpbmdlcnByaW50GBAgASgJQgiSvpIBA9A/AUgOiAEBGjYKFEV2ZW50U3RyZWFtVGFnc0VudHJ5EgsKA2tleRgBIAEoCRINCgV2YWx1ZRgCIAEoCToCOAFCCgoIX3VzZXJfaWRCCwoJX3VzZXJfa2V5QgwKCl9jbGllbnRfaXBCDQoLX3VzZXJfYWdlbnRCEwoRX3BsYXRmb3JtX3R5cGVfaWRCFQoTX2Jyb3dzZXJfdHJhY2tlcl9pZEIUChJfaXNfdHJ1c3RlZF9zb3VyY2VCDgoMX3VzZXJfb3JpZ2luQgkKB190YXJnZXRCDQoLX2V2ZW50X3R5cGVCCwoJX2FwcF9uYW1lQh4KHF9pbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHNCEgoQX2F1dGhfc2Vzc2lvbl9pZEITChFfaHR0cF9maW5nZXJwcmludEISChBfdGxzX2ZpbmdlcnByaW50QjBaLmdpdGh1Yi5yYnguY29tL3JvYmxveC9zY2hlbWEtcHJvdG9nZW4vZ28vZXZlbnRiBnByb3RvMw", [d.file_event_event_field_options]);
    var m = e.i(861856);
    let g = (0, o.fileDesc)("CiBldmVudHN0cmVhbS93ZWIvd2ViX3ZpdGFscy5wcm90bxIXZXZlbnRzdHJlYW0uZXZlbnRpbmdlc3QitQUKCVdlYlZpdGFscxInCg9sb2NhbF90aW1lc3RhbXAYASABKAlCCaK+kgEECgJsdEgAiAEBEi0KD3VzZXJfZXZlbnRfYmFzZRgCIAEoCzIULmV2ZW50LlVzZXJFdmVudEJhc2USHgoEcGFnZRgDIAEoCUILor6SAQYKBHBhZ2VIAYgBARIcCgN1cmwYBCABKAlCCqK+kgEFCgN1cmxIAogBARIfCgZsY3BfbXMYBSABKAFCCqK+kgEFCgNsY3BIA4gBARIfCgZmY3BfbXMYBiABKAFCCqK+kgEFCgNmY3BIBIgBARIhCgd0dGZiX21zGAcgASgBQguivpIBBgoEdHRmYkgFiAEBEhwKA2NscxgIIAEoAUIKor6SAQUKA2Nsc0gGiAEBEh8KBmlucF9tcxgJIAEoAUIKor6SAQUKA2lucEgHiAEBEjMKD3JlbmRlcl9wbGF0Zm9ybRgKIAEoCUIVor6SARAKDnJlbmRlclBsYXRmb3JtSAiIAQE6ygHK/JIBIwoMaW5nZXN0X3Byb3RvEgp3ZWJfdml0YWxzIgdkcyxob3Vy2vySAQYIiCcQgATi/JIBUCIDd3d3OjMKBFVzZXISDUNvbnN1bWVyIEFwcHMaGVBsYXRmb3JtcyAtIFdlYiAmIEJhY2tlbmQguRNCCyNjcC1iYWNrZW5kSgdQSDNQS01Y6vySATYKIGV2ZW50c3RyZWFtL3dlYi93ZWJfdml0YWxzLnByb3RvEhAKA3d3dxIJd2ViVml0YWxzGAf6/JIBAggBQhIKEF9sb2NhbF90aW1lc3RhbXBCBwoFX3BhZ2VCBgoEX3VybEIJCgdfbGNwX21zQgkKB19mY3BfbXNCCgoIX3R0ZmJfbXNCBgoEX2Nsc0IJCgdfaW5wX21zQhIKEF9yZW5kZXJfcGxhdGZvcm1COlo4Z2l0aHViLnJieC5jb20vcm9ibG94L3NjaGVtYS1wcm90b2dlbi9nby9ldmVudHN0cmVhbS93ZWJiBnByb3RvMw", [d.file_event_event_field_options, c, m.file_eventstream_core_hive_table_message_options]),
        p = (0, u.messageDesc)(g, 0);
    var h = e.i(704908),
        f = e.i(559659),
        b = e.i(358239);
    let A = (0, f.createFireTelemetryHistogram)("WWW_PageTelemetry", {}),
        y = {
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
        v = /[^A-Za-z0-9_]/g,
        w = {
            ttfb: "TTFB",
            fcp: "FCP",
            lcp: "LCP",
            inp: "INP",
            cls: "CLS",
            interactive: "Interactive",
            paintToInteractive: "PaintToInteractive"
        };
    var C = e.i(245837);
    let x = () => ({
            started: !1,
            pageName: void 0,
            measurements: {},
            hydratedAt: void 0,
            sent: !1
        }),
        I = x(),
        S = e => t => {
            I.measurements[e] = {
                value: t.value
            }
        };
    e.s(["default", 0, function(e) {
        let {
            pageName: o
        } = e;
        return (0, n.useEffect)(() => {
            I.started || (I.started = !0, I.pageName = o, I.hydratedAt = i.document?.visibilityState !== "hidden" || "prerendering" in i.document && !0 === i.document.prerendering ? performance.now() : void 0, (0, r.onLCP)(S("lcp")), (0, r.onFCP)(S("fcp")), (0, r.onTTFB)(S("ttfb")), (0, r.onCLS)(S("cls")), (0, r.onINP)(S("inp")))
        }, []), (0, n.useEffect)(() => {
            let e = () => {
                "hidden" === document.visibilityState && (() => {
                    if (I.sent) return;
                    I.sent = !0;
                    let {
                        measurements: e,
                        hydratedAt: n
                    } = I, r = function(e) {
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
                        let u = n.lcp?.value,
                            d = n.fcp?.value,
                            c = n.ttfb?.value,
                            m = n.cls?.value,
                            g = n.inp?.value;
                        if ([u, d, c, m, g].some(e => "number" == typeof e)) try {
                            ((null == t || a !== e) && (t = new h.EventStreamClient({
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
                                    lcpMs: u,
                                    fcpMs: d,
                                    ttfbMs: c,
                                    cls: m,
                                    inpMs: g,
                                    renderPlatform: o
                                }).catch(() => {}),
                                function(e, t, a) {
                                    if (!e) return;
                                    let n = (void 0 === t || "" === t ? "Unknown" : t).replace(v, "_");
                                    if (Math.random() >= (y[n] ?? .05)) return;
                                    let {
                                        appType: r,
                                        browser: i,
                                        deviceType: l,
                                        operatingSystem: s
                                    } = (0, b.getDeviceClient)(), o = {
                                        appType: r,
                                        browser: i,
                                        host: a,
                                        deviceType: l,
                                        os: s
                                    }, u = !1;
                                    for (let [t, a] of Object.entries(w)) {
                                        let r = e[t]?.value;
                                        "number" == typeof r && (A(`PagePerf_${a}_${n}`, o, r), u = !0)
                                    }
                                    u && (0, f.flushTelemetryHistograms)()
                                }(n, l, o)
                        } catch (e) {
                            console.error("[PERF] Failed to send web vitals:", e)
                        }
                    }(C.default.apiGatewayUrl, e, (0, l.getCurrentUser)()?.id, o, I.pageName, "nextjs")
                })()
            };
            return document.addEventListener("visibilitychange", e), () => {
                document.removeEventListener("visibilitychange", e)
            }
        }, [o]), null
    }, "resetDocumentLoadForTests", 0, () => {
        I = x()
    }], 8888)
}, 967069, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(526005),
        n = e.i(708923),
        r = e.i(965707),
        i = e.i(906041),
        l = e.i(587541),
        s = e.i(690255),
        o = e.i(801827),
        u = e.i(360702),
        d = e.i(883355),
        c = e.i(646424),
        m = e.i(519003);
    e.i(350223);
    var g = e.i(874296);
    let p = g.object({
            cooldownPeriodInMs: g.number()
        }),
        h = g.object({
            id: g.string(),
            agreementType: g.string(),
            clientType: g.literal(["Web"]),
            regulationType: g.string(),
            displayUrl: g.string(),
            agreementBodyText: g.nullish(g.string()),
            action: g.optional(g.string())
        }),
        f = g.array(h),
        b = u.AsyncResult.fn(async e => {
            let t = d.getItem("userAgreements");
            if (t?.version === 0) {
                let a = t.data[e];
                if (null != a) {
                    let {
                        cooldownPeriodInMs: e
                    } = await c.get((0, m.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-agreements-policy"), p, {
                        credentials: "include"
                    }).getOrDefault({
                        cooldownPeriodInMs: 864e5
                    });
                    if (Date.now() < a + e) return (0, u.ok)([])
                }
            }
            return c.get((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/agreements-resolution/web"), f, {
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
            userId: u
        } = e, d = (0, o.useTranslations)("CommonUI.UserAgreements"), {
            data: g
        } = (0, n.useQuery)({
            queryKey: ["outstanding-user-agreements", u],
            queryFn: () => b(u).getOrThrow(),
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
                }, c.postUntyped((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/acceptances"), t, {
                    credentials: "include"
                })).getOrThrow()
            }
        }), h = g?.find(e => null != e.agreementBodyText)?.agreementBodyText;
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
                        children: h ?? d("Modal.Body")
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

//# debugId=7376e6df-714a-112d-8942-78c2f4743864
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0zg2ohtqekr-x.js.map