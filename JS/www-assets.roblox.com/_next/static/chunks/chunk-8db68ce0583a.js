;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "2b5eb24f-2132-82d2-df66-b67cb2bfac33")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 603134, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(865581),
        a = e.i(432464),
        r = e.i(910030),
        l = e.i(391855),
        i = e.i(778579),
        s = e.i(981498);
    let o = (0, n.default)(() => e.A(599449).then(e => (e.setChatEventSender(i.sendEventWithTarget), (0, s.trackAppShellCounter)("ChatLoad", {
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
            showPlayButton: n
        } = e;
        return (0, t.jsx)(a.ErrorBoundary, {
            onError: () => {
                (0, s.trackAppShellCounter)("ChatLoad", {
                    outcome: "crashed"
                })
            },
            children: (0, t.jsx)(l.QueryClientProvider, {
                client: c,
                children: (0, t.jsx)(o, {
                    showPlayButton: n
                })
            })
        })
    }])
}, 275318, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(519003);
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

     ${(0,n.getPageBaseUrls)().wwwRoblox.withPath("/info/account-safety").toString()}
    `)
        }, []), null
    }])
}, 336716, e => {
    "use strict";
    var t = e.i(646424),
        n = e.i(519003),
        a = e.i(686790);
    e.i(350223);
    var r = e.i(874296);
    let l = r.object({
            cookieName: r.string(),
            description: r.catch(r.literal([null, "Description.RBXIDCHECK", "Description.ROBLOSECURITY", "Description.GuestData", "Description.RBXEventTrackerV2", "Description.RBXImageCache", "Description.RbxWasmDeviceProbe", "Description.RBXcp", "Description._cfduid", "Description.HelpCenterSession", "Description.IclVisitorLangJs", "Description.HasGmid", "Description.RbxIp2", "Description.RbxAssetCaching", "Description.RbxIxpSettings", "Description.RbxUserSettings", "Description.WpmlBrowserRedirectTest", "Description.CookieT", "Description.RBXViralAcquisition", "Description.RBXSource", "Description.RBXSessionTracking"]), null)
        }),
        i = r.object({
            ShouldDisplayCookieBannerV3: r.boolean(),
            NonEssentialCookieList: r.array(r.string()),
            EssentialCookieList: r.array(l),
            RestrictNonEssentialTrackingConsent: r.catch(r.optional(r.boolean()), void 0)
        });
    e.s(["getCookiePolicy", 0, () => t.get((0, n.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/cookie-policy"), i, {
        credentials: "include"
    }).inspect(e => {
        (0, a.setTrackingRestriction)(e.RestrictNonEssentialTrackingConsent)
    })], 336716)
}, 809094, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(708923),
        r = e.i(545819),
        l = e.i(784859),
        i = e.i(336716),
        s = e.i(686790),
        o = e.i(865581),
        c = e.i(307966),
        u = e.i(801827),
        d = e.i(536982),
        m = e.i(690255);
    let g = (0, o.default)(() => e.A(31611), {
            loadableGenerated: {
                modules: [358424]
            }
        }),
        p = "{privacyPolicyLink}";

    function b(e) {
        let {
            cookiePolicy: a,
            onClose: r
        } = e, [l, i] = (0, n.useState)(!1), {
            wwwRoblox: o
        } = (0, d.usePageBaseUrls)(), b = (0, u.useTranslations)("Feature.Tracking"), h = (0, u.useTranslations)("CommonUI.Controls"), A = b("Description.CookieBannerContent", {
            privacyPolicyLink: p
        }), f = A.indexOf(p), y = e => {
            (0, s.setUserConsent)(e, a.NonEssentialCookieList), r()
        };
        return (0, t.jsxs)("div", {
            className: "sticky bottom-[0] [z-index:1] bg-surface-100",
            children: [(0, t.jsxs)("div", {
                className: "flex flex-col gap-small padding-large",
                children: [(0, t.jsxs)("p", {
                    className: "text-body-medium content-default",
                    children: [A.substring(0, f), (0, t.jsx)(m.Link, {
                        href: o.withPath("/info/privacy"),
                        target: "_blank",
                        rel: "noreferrer",
                        className: "content-link",
                        children: b("Description.PrivacyPolicy")
                    }), A.substring(f + p.length)]
                }), (0, t.jsxs)("div", {
                    className: "flex justify-between",
                    children: [(0, t.jsx)(c.Button, {
                        variant: "Link",
                        onClick: () => {
                            i(!0)
                        },
                        children: b("Action.SetCookieOptions")
                    }), (0, t.jsxs)("div", {
                        className: "flex gap-large",
                        children: [(0, t.jsx)(c.Button, {
                            variant: "Standard",
                            onClick: () => {
                                y([])
                            },
                            children: h("Action.DeclineAll")
                        }), (0, t.jsx)(c.Button, {
                            variant: "Emphasis",
                            onClick: () => {
                                y(a.NonEssentialCookieList)
                            },
                            children: h("Action.AcceptAll")
                        })]
                    })]
                })]
            }), l ? (0, t.jsx)(g, {
                cookiePolicy: a,
                onSubmit: () => {
                    r()
                },
                onClose: () => {
                    i(!1)
                }
            }) : null]
        })
    }
    e.s(["default", 0, function() {
        let e = (0, n.useRef)(() => l.isClient ? r.get("RBXcb") : null),
            o = !!e.current()?.value,
            {
                data: c,
                isLoading: u
            } = (0, a.useQuery)({
                queryKey: ["cookie-policy"],
                queryFn: () => (0, i.getCookiePolicy)().getOrThrow(),
                enabled: !o,
                staleTime: 1 / 0
            }),
            [d, m] = (0, n.useState)(!1),
            g = c?.ShouldDisplayCookieBannerV3 && c.EssentialCookieList.length > 0,
            p = !o && !u && !g;
        return (0, n.useEffect)(() => {
            p && null != c && (0, s.setUserConsent)(c.NonEssentialCookieList, c.NonEssentialCookieList)
        }, [p, c]), o || !g || d ? null : (0, t.jsx)(b, {
            cookiePolicy: c,
            onClose: () => {
                m(!0)
            }
        })
    }], 809094)
}, 963157, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(307966),
        r = e.i(353837),
        l = e.i(495479),
        i = e.i(797928);
    let s = "configurewebapps:overrideschanged",
        o = e => {
            let {
                fields: o
            } = e, c = (0, n.useCallback)(() => o.map(e => e.read()), [o]), [u, d] = (0, n.useState)(c), [m, g] = (0, n.useState)(u), [p, b] = (0, n.useState)(!1), h = u.some(e => "" !== e), A = (0, n.useRef)(u);
            A.current = u;
            let f = (0, n.useCallback)(() => {
                let e = c(),
                    t = A.current;
                e.every((e, n) => e === t[n]) || (g(n => n.map((n, a) => n === t[a] ? e[a] ?? "" : n)), d(e), b(!0))
            }, [c]);
            (0, n.useEffect)(() => (window.addEventListener(s, f), () => {
                window.removeEventListener(s, f)
            }), [f]);
            let y = (e, t) => {
                    let n = o[e];
                    if (null == n) return;
                    n.write(t), b(!0);
                    let a = n.read(),
                        r = t => t.map((t, n) => n === e ? a : t);
                    d(r), g(r)
                },
                v = o.map((e, t) => p || !u[t] ? null : e.warning?.(u[t]) ?? null),
                C = o.map((e, t) => u[t] ? `${e.summaryLabel}: ${u[t]}${v[t]?" (not served)":""}` : "").filter(Boolean).join(" · ");
            return (0, t.jsx)("div", {
                className: "env-overrides-overlay flex bg-surface-100 radius-medium",
                children: (0, t.jsxs)(l.Popover, {
                    onOpenChange: e => {
                        e && f()
                    },
                    children: [(0, t.jsx)(l.PopoverTrigger, {
                        asChild: !0,
                        children: (0, t.jsx)(a.Button, {
                            size: "Small",
                            variant: h ? "Alert" : "Standard",
                            icon: h ? "icon-filled-triangle-exclamation" : "icon-regular-gear",
                            children: h ? C : "env"
                        })
                    }), (0, t.jsxs)(l.PopoverContent, {
                        side: "top",
                        align: "start",
                        ariaLabel: "Environment overrides",
                        className: "env-overrides-overlay-panel bg-surface-100 stroke-standard stroke-default radius-medium padding-medium shadow-transient-high flex flex-col gap-medium",
                        children: [(0, t.jsxs)("div", {
                            className: "flex items-center justify-between gap-medium",
                            children: [(0, t.jsx)("span", {
                                className: "text-title-small",
                                children: "Environment overrides"
                            }), (0, t.jsx)(l.PopoverClose, {
                                asChild: !0,
                                children: (0, t.jsx)(r.IconButton, {
                                    icon: "icon-regular-x",
                                    ariaLabel: "Close",
                                    size: "Small",
                                    variant: "Utility"
                                })
                            })]
                        }), o.map((e, n) => (0, t.jsxs)("div", {
                            className: "flex flex-col gap-xsmall",
                            children: [(0, t.jsx)(i.TextInput, {
                                label: e.label,
                                helperText: `current: ${""===u[n]?e.emptyText:u[n]??""}`,
                                size: "Small",
                                placeholder: e.placeholder,
                                value: m[n] ?? "",
                                onChange: e => {
                                    let {
                                        value: t
                                    } = e.target;
                                    g(e => e.map((e, a) => a === n ? t : e))
                                }
                            }), v[n] && (0, t.jsx)("span", {
                                role: "alert",
                                className: "text-caption-medium content-system-alert",
                                children: v[n]
                            }), (0, t.jsxs)("div", {
                                className: "flex gap-small",
                                children: [(0, t.jsx)(a.Button, {
                                    size: "Small",
                                    variant: "Emphasis",
                                    onClick: () => {
                                        y(n, m[n] ?? "")
                                    },
                                    children: "Set"
                                }), (0, t.jsx)(a.Button, {
                                    size: "Small",
                                    variant: "Standard",
                                    onClick: () => {
                                        y(n, "")
                                    },
                                    children: "Clear"
                                })]
                            })]
                        }, e.label)), p && (0, t.jsx)(a.Button, {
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
    var c = e.i(357355),
        u = e.i(586588),
        d = e.i(940311);
    let m = "mrrouter-env",
        g = /^(\d+)-/,
        p = /@(\d+)-/,
        b = {
            label: "MrRouter env",
            summaryLabel: "env",
            placeholder: "e.g. 19563-website-ne",
            emptyText: "default routing",
            read: d.getMrRouterEnvName,
            write: e => {
                (0, d.setMrRouterEnvName)(e), window.dispatchEvent(new Event(s))
            },
            warning: e => {
                let t = g.exec(e)?.[1],
                    n = c.document?.getElementById("rbx-sentry-config")?.dataset.release;
                return null == t || null == n || "" === n || p.exec(n)?.[1] === t ? null : `This page came from ${n}, not ${e}. The env may be missing, expired, or still deploying.`
            }
        },
        h = [b];
    e.s(["default", 0, function() {
        let [e, a] = (0, n.useState)(!1);
        return (0, n.useEffect)(() => {
            var e;
            let t, n, r;
            (null == (r = null == c.window ? null : (e = c.window.location.href, t = u.AnyUrl.parse(e).getOrNull(), n = t?.searchParams.get(m), null == t || null == n ? null : ((0, d.setMrRouterEnvName)(n.trim()), t.withSearchParams(t.searchParams.copyAndDelete(m)).toString()))) || (c.window?.location.replace(r), 0)) && (window.MrRouter = {
                getEnvName: d.getMrRouterEnvName,
                setEnvName: e => {
                    b.write(e ?? "")
                }
            }, a(!("Cypress" in window)))
        }, []), e ? (0, t.jsx)(o, {
            fields: h
        }) : null
    }], 963157)
}, 310119, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(708923),
        a = e.i(371847);
    let r = (0, e.i(865581).default)(() => e.A(389897), {
        loadableGenerated: {
            modules: [63400]
        }
    });

    function l(e) {
        let {
            userId: n,
            children: l
        } = e, [i, s] = (0, a.useState)(!1);
        return (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("button", {
                type: "button",
                className: "flex items-center gap-xsmall hover:content-emphasis",
                onClick: () => {
                    s(!0)
                },
                children: l
            }), i && (0, t.jsx)(r, {
                userId: n,
                onClose: () => {
                    s(!1)
                }
            })]
        })
    }
    var i = e.i(536982),
        s = e.i(690255),
        o = e.i(931243),
        c = e.i(801827);
    let u = {
        src: e.i(407175).default,
        width: 60,
        height: 29,
        blurWidth: 8,
        blurHeight: 4,
        blurDataURL: "data:image/webp;base64,UklGRg4BAABXRUJQVlA4TAEBAAAvB8AAEM1VICICHgiwCQAAAIANAFQAAAIACgcAAAAAAAAAAABAAAAAAAAAAQEQkIBAhEgAqAMAAPBAgE0AAAAAzv8VckQCFAoAAAAAAAAAAAAAAAAAAAAAAAAAAQAAAqAACsUcoPJAAEgAAAAAzr89A0OYwYC3AWADAAAAGAAAAAAAAAAAAAAAAGAAhgwAZrYB8HsgBCcAAAAA538PAKABAAAAAAAAAAAAAAAqAABiAAAAAAAAAAAAAAAADQBAplquJLrWnfUvV1rWZwQN//F8EmmH0srZFcM7alhirvGhF8Uc0s866EDBFzY00sN3gSB5hZ6wAyW17l1BdSRju1E/GgA="
    };

    function d() {
        let e = (0, c.useTranslations)("CommonUI.Features");
        return (0, t.jsxs)(t.Fragment, {
            children: [e("Label.YourPrivacyChoices"), (0, t.jsx)(o.default, {
                src: u,
                alt: "",
                className: "width-800"
            })]
        })
    }

    function m() {
        let {
            wwwRoblox: e
        } = (0, i.usePageBaseUrls)();
        return (0, t.jsx)(s.Link, {
            href: e.withPath("/my/account").withFragment("!/privacy"),
            target: "_blank",
            rel: "noreferrer",
            className: "flex items-center gap-xsmall hover:content-emphasis",
            children: (0, t.jsx)(d, {})
        })
    }
    var g = e.i(233971);
    e.s(["default", 0, function(e) {
        let {
            userId: a
        } = e, {
            data: r
        } = (0, n.useQuery)({
            queryKey: ["isYourPrivacyChoicesModalEnabled"],
            queryFn: () => (0, g.getIsYourPrivacyChoicesModalEnabled)().getOrThrow(),
            placeholderData: !1,
            staleTime: 1 / 0
        });
        return r ? (0, t.jsx)(l, {
            userId: a,
            children: (0, t.jsx)(d, {})
        }) : (0, t.jsx)(m, {})
    }], 310119)
}, 268957, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(865581),
        r = e.i(708923),
        l = e.i(801827),
        i = e.i(336716);
    let s = (0, a.default)(() => e.A(31611), {
        loadableGenerated: {
            modules: [358424]
        }
    });
    e.s(["default", 0, function() {
        let e = (0, l.useTranslations)("Feature.Tracking"),
            {
                data: a
            } = (0, r.useQuery)({
                queryKey: ["cookie-policy"],
                queryFn: () => (0, i.getCookiePolicy)().getOrThrow(),
                staleTime: 1 / 0
            }),
            [o, c] = (0, n.useState)(!1),
            u = () => {
                c(!1)
            };
        return null != a && a.EssentialCookieList.length > 0 ? (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("button", {
                type: "button",
                onClick: () => {
                    c(!0)
                },
                className: "hover:content-emphasis",
                children: e("Heading.CookieSettings")
            }), o ? (0, t.jsx)(s, {
                cookiePolicy: a,
                onSubmit: u,
                onClose: u
            }) : null]
        }) : null
    }])
}, 547434, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(865581),
        a = e.i(931070);
    let r = e => e.toLowerCase().replace(/\/+$/u, "") || "/",
        l = new Set(["/", "/createaccount"]),
        i = new Set(["/", "/createaccount", "/giftcards"]),
        s = (0, n.default)(() => e.A(339834), {
            loadableGenerated: {
                modules: [105584]
            }
        });
    e.s(["default", 0, function(e) {
        let {
            userId: n,
            variant: o
        } = e, c = (0, a.usePath)();
        return null != n || i.has(r(c)) ? (0, t.jsx)(s, {
            userId: n,
            isSignUpOrLandingPage: l.has(r(c)),
            variant: o
        }) : null
    }], 547434)
}, 115718, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(865581),
        a = e.i(371847),
        r = e.i(652447),
        l = e.i(736536),
        i = e.i(145420);
    let s = (0, n.default)(() => e.A(802269), {
            loadableGenerated: {
                modules: [412516]
            },
            ssr: !1
        }),
        {
            ModalEvent: o
        } = l.default,
        c = e => {
            e()
        },
        u = !1,
        d = {
            mount: () => {
                u = !0, c(() => l.default.mountSearchLanding())
            },
            show: e => {
                c(() => l.default.showSearchLanding(e))
            },
            updateSessionInfo: e => {
                c(() => l.default.updateSessionInfo(e))
            }
        };
    e.s(["default", 0, function() {
        let [e, n] = (0, a.useState)(null), l = (0, a.useRef)(!1), c = (0, a.useRef)(null);
        (0, a.useEffect)(() => {
            let e = () => {
                    let e = document.getElementById("search-landing-root");
                    null === e ? (0, i.fireEvent)("SearchLandingPageMountError") : n(e)
                },
                t = e => {
                    l.current || (c.current = (e => {
                        if (!(e instanceof CustomEvent)) return null;
                        let t = e.detail;
                        return "object" == typeof t && null !== t && "sessionInfo" in t ? String(t.sessionInfo) : null
                    })(e))
                };
            return window.addEventListener(o.MountSearchLanding, e), window.addEventListener(o.ShowSearchLanding, t), u && e(), () => {
                window.removeEventListener(o.MountSearchLanding, e), window.removeEventListener(o.ShowSearchLanding, t)
            }
        }, []);
        let m = (0, a.useCallback)(() => {
            if (l.current = !0, null !== c.current) {
                let e = c.current;
                c.current = null, d.show(e)
            }
        }, []);
        return e ? (0, r.createPortal)((0, t.jsx)(s, {
            onReady: m
        }), e) : null
    }, "resetMountRequestForTests", 0, () => {
        u = !1
    }, "searchLandingCapability", 0, d])
}, 776771, e => {
    "use strict";
    let t;
    var n, a = e.i(809804),
        r = e.i(865581),
        l = e.i(371847),
        i = e.i(285586),
        s = e.i(708923);
    e.i(350223);
    var o = e.i(874296),
        c = e.i(646424),
        u = e.i(552566),
        d = e.i(587541),
        m = e.i(116163),
        g = e.i(519003),
        p = e.i(380952),
        b = e.i(217827),
        h = e.i(360702),
        A = e.i(645020),
        f = e.i(932598),
        y = e.i(353296),
        v = e.i(383610),
        C = e.i(805502),
        Z = e.i(207887),
        w = e.i(431545);
    let N = (e, t) => ["trustedFriendAction", e, t?.join(",") ?? void 0],
        V = "RemoveTrustedConnection",
        x = "AddTrustedConnectionViaLink",
        S = "AddTrustedFriendDoubleOptin",
        E = "AddTrustedFriendWithVpc",
        I = "AcceptTrustedFriendViaLinkWithVpcRecipient",
        B = "AcceptTrustedFriendWithVpcRecipient",
        X = "AcceptTrustedFriendViaLink",
        G = "AcceptTrustedFriend",
        W = "PendingTrustedConnection",
        T = "PendingIncomingTrustedConnection",
        R = {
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
        F = "Friends",
        L = "RequestReceived",
        j = "TrustedFriends",
        Y = "NotFriends",
        k = {
            [V]: j,
            [x]: Y,
            [S]: F,
            [E]: F,
            [W]: F,
            [I]: L,
            [B]: L,
            [X]: L,
            [G]: L,
            [T]: L
        },
        P = "trustedFriendsOk",
        U = "sendTrustedFriendRequest",
        J = "acceptTrustedFriend",
        D = "acceptTrustedFriendViaLink",
        z = "vpcUpsell",
        M = "vpcLinkRecipientUpsell",
        _ = "noop",
        H = "addViaLinkEmpty",
        Q = {
            [V]: {
                primary: {
                    textKey: "Action.OK"
                },
                handler: P
            },
            [x]: {
                primary: {
                    textKey: "Button.AddViaLink"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: H
            },
            [S]: {
                primary: {
                    textKey: "Action.Add"
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: U
            },
            [E]: {
                primary: {
                    textKey: "Action.Add",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: z
            },
            [B]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: z
            },
            [X]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: D
            },
            [G]: {
                primary: {
                    textKey: "Action.Accept"
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: J
            },
            [I]: {
                primary: {
                    textKey: "Action.Accept",
                    showVpcIcon: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: M
            },
            [W]: {
                primary: {
                    textKey: "Action.Add",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Button.DontAdd"
                },
                handler: _
            },
            [T]: {
                primary: {
                    textKey: "Action.Accept",
                    isDisabled: !0
                },
                secondary: {
                    textKey: "Action.DontAccept"
                },
                handler: _
            }
        },
        O = {
            [F]: {
                title: "TrustedFriend.Label.AddTrustedFriend",
                description: "Description.DoMoreWithTrustedFriends"
            },
            [Y]: {
                title: "TrustedFriend.Label.AddTrustedFriend",
                description: "Description.DoMoreWithTrustedFriends"
            },
            [L]: {
                title: "TrustedFriend.AddBack.Header",
                description: "TrustedFriends.InfoLabel.FriendsRename"
            },
            ShareLinkReceiver: {
                title: "TrustedFriend.AddBack.Header",
                description: "TrustedFriends.InfoLabel.FriendsRename"
            },
            [j]: {
                title: "TrustedFriend.Info.Modal.Header",
                description: "Description.YouCanDoMoreWithTrustedFriends"
            }
        };
    var K = e.i(391855);
    let q = (0, l.createContext)(null),
        $ = () => {
            let e = (0, l.useContext)(q);
            if (null == e) throw Error("TrustedFriendsModal needs a TrustedFriendsModalHostContext provider");
            return e
        };
    var ee = e.i(245837),
        et = e.i(10224);
    let en = () => `${ee.default.friendsApi}/v1`,
        ea = () => ({
            retryable: !0,
            withCredentials: !0
        });
    async function er(e) {
        let t = {
                url: `${en()}/users/${e}/accept-trusted-friend-request`,
                ...ea()
            },
            {
                data: n
            } = await et.post(t, {});
        return n
    }
    async function el(e, t) {
        let n = t ? `?source=${encodeURIComponent(t)}` : "",
            a = {
                url: `${en()}/users/${e}/send-trusted-friend-request${n}`,
                ...ea()
            },
            {
                data: r
            } = await et.post(a, {});
        return r
    }
    async function ei(e, t) {
        let n = {
                url: `${en()}/users/${e}/validate-trusted-friend-link`,
                ...ea()
            },
            {
                data: a
            } = await et.post(n, {
                Tokens: t
            });
        return a
    }
    async function es(e, t) {
        let n = {
                url: `${en()}/users/${e}/add-trusted-friend-from-link`,
                ...ea()
            },
            {
                data: a
            } = await et.post(n, {
                Tokens: t
            });
        return a
    }
    async function eo(e) {
        let t = {
                url: `${en()}/users/${e}/create-trusted-friend-link`,
                ...ea()
            },
            {
                data: n
            } = await et.post(t, {});
        return n
    }
    async function ec(e, t) {
        let n = t?.friendRequestToken && Array.isArray(t.friendRequestToken) ? t.friendRequestToken.join(",") : void 0,
            a = {
                url: `${ee.default.apiGatewayUrl}/profile-platform-api/v1/profiles/get`,
                ...ea()
            },
            {
                data: r
            } = await et.post(a, {
                profileType: "User",
                profileId: e,
                components: [{
                    component: "TrustedFriendActions",
                    context: n
                }]
            });
        return r.components?.TrustedFriendActions?.action
    }
    async function eu(e) {
        if ("u" > typeof ClipboardItem && "function" == typeof navigator.clipboard.write) {
            let t = e.then(e => new Blob([e], {
                    type: "text/plain"
                })),
                n = new ClipboardItem({
                    "text/plain": t
                });
            await Promise.all([navigator.clipboard.write([n]), t]);
            return
        }
        await navigator.clipboard.writeText(await e)
    }
    async function ed(e, t) {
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
    var em = ((n = {})[n.Invalid = 0] = "Invalid", n[n.PlayerSearch = 1] = "PlayerSearch", n[n.InGame = 2] = "InGame", n[n.UserProfile = 3] = "UserProfile", n[n.QqContactImporter = 4] = "QqContactImporter", n[n.WeChatContactImporter = 5] = "WeChatContactImporter", n[n.QrCode = 6] = "QrCode", n[n.ProfileShare = 7] = "ProfileShare", n[n.PhoneContactImporter = 8] = "PhoneContactImporter", n[n.OffNetworkFriendLink = 9] = "OffNetworkFriendLink", n[n.FriendRecommendations = 10] = "FriendRecommendations", n),
        eg = e.i(735697);
    let ep = {
            [em.QrCode]: {
                iconName: "icon-filled-squares-grid-qr",
                translationKey: R.friendRequestOriginQrCode
            },
            [em.PhoneContactImporter]: {
                iconName: "icon-filled-smartphone-portrait",
                translationKey: R.friendRequestOriginPhoneContactImporter
            },
            [em.PlayerSearch]: {
                iconName: "icon-filled-magnifying-glass",
                translationKey: R.friendRequestOriginPlayerSearch
            }
        },
        eb = {
            mutualFriendCount: 0
        };

    function eh(e) {
        if ("string" == typeof e) {
            let t = Date.parse(e);
            return Number.isFinite(t) ? Math.floor(t / 1e3) : void 0
        }
        if ("object" == typeof e && null !== e && "seconds" in e) {
            let t = e.seconds;
            return "number" == typeof t && t > 0 ? t : void 0
        }
    }
    let eA = e => {
            let {
                userId: t
            } = e, {
                translate: n
            } = (0, w.useTranslation)(), {
                AvatarHeadshot: r,
                useUserNames: i
            } = $(), {
                data: o,
                isSuccess: c,
                isFetching: u
            } = (0, s.useQuery)({
                queryKey: ["multiProfileInsights", t],
                queryFn: () => (0, eg.fetchMultiProfileInsights)(t),
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [d, m] = (0, l.useState)(eb);
            (0, l.useEffect)(() => {
                if (!c) return void m(eb);
                let e = o.userInsights?.find(e => e.targetUser === t || String(e.targetUser) === String(t)),
                    n = e?.profileInsights;
                m(function(e) {
                    let t, n, a, r;
                    if (0 === e.length) return {
                        mutualFriendCount: 0
                    };
                    let l = 0;
                    for (let i of e) {
                        i.userAgeVerifiedBracket && (a = i.userAgeVerifiedBracket);
                        let e = i.mutualFriendInsight?.mutualFriends;
                        e && (l = Object.keys(e).length);
                        let s = i.friendshipAgeInsight,
                            o = eh(s?.friendsSinceDateTime);
                        o && (t = o);
                        let c = i.accountCreationDateInsight,
                            u = eh(c?.accountCreatedDateTime);
                        u && (n = new Date(1e3 * u).getFullYear());
                        let d = i.friendRequestOriginInsight;
                        d?.friendRequestOriginSource && (r = ep[d.friendRequestOriginSource])
                    }
                    return {
                        mutualFriendCount: l,
                        friendshipStartUnixSeconds: t,
                        accountCreationYear: n,
                        userAgeVerifiedBracketCatalogKey: a,
                        friendRequestOriginDisplay: r
                    }
                }(Array.isArray(n) ? n : []))
            }, [o, c, t]);
            let {
                mutualFriendCount: g,
                friendshipStartUnixSeconds: p,
                accountCreationYear: b,
                userAgeVerifiedBracketCatalogKey: h,
                friendRequestOriginDisplay: A
            } = d, f = i(t), y = (0, l.useMemo)(() => (function(e, t, n) {
                if (null == e || e <= 0) return "";
                let a = Math.floor(Math.max(0, ((void 0) ?? Math.floor(Date.now() / 1e3)) - e) / 60 / 60 / 24);
                if (a >= 365) {
                    let e = Math.floor(a / 365);
                    return 1 === e ? t(n.connectedOneYear) : t(n.connectedNumYears, {
                        num: e
                    })
                }
                if (a >= 30) {
                    let e = Math.floor(a / 30);
                    return 1 === e ? t(n.connectedOneMonth) : t(n.connectedNumMonths, {
                        num: e
                    })
                }
                return 1 === a ? t(n.connectedOneDay) : a > 1 ? t(n.connectedNumDays, {
                    num: a
                }) : t(n.newFriend)
            })(p, n, R), [p, n]), v = h ?? "", Z = v ? n(v) : "", N = Z ? `${n(R.ageGroupLabel)} ${Z}` : "", V = (0, l.useMemo)(() => [{
                id: "age-group",
                iconName: "icon-filled-shield-check",
                label: N
            }, y ? {
                id: "friendship-duration",
                iconName: "icon-filled-calendar",
                label: y
            } : {
                id: "not-a-friend",
                iconName: "icon-filled-triangle-exclamation",
                label: n(R.notAFriend)
            }, g > 0 ? {
                id: "mutual-friends",
                iconName: "icon-filled-two-people",
                label: n(R.mutualFriends, {
                    numConnections: g
                })
            } : {
                id: "no-mutual-friends",
                iconName: "icon-filled-triangle-exclamation",
                label: n(R.noMutualFriends)
            }, ...A ? [{
                id: "friend-request-origin",
                iconName: A.iconName,
                label: n(A.translationKey)
            }] : [], {
                id: "joined-year",
                iconName: "icon-filled-circle-i",
                label: n(R.joinedInYear, {
                    year: b ?? ""
                })
            }].filter(e => {
                var t;
                return !!(t = e.label) && ("string" != typeof t || t.length > 0)
            }), [b, N, y, A, g, n]);
            return (0, a.jsxs)("div", {
                className: "radius-large bg-shift-100 padding-large flex flex-col gap-large",
                children: [(0, a.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [(0, a.jsxs)("div", {
                        className: "trusted-friend-social-avatar-circle bg-shift-200",
                        children: [(0, a.jsx)(r, {
                            userId: t,
                            className: "trusted-friend-social-avatar-thumb radius-circle"
                        }), (0, a.jsx)("div", {
                            className: "trusted-friend-social-avatar-loading-overlay",
                            "aria-hidden": !0
                        })]
                    }), (0, a.jsxs)("div", {
                        className: "flex flex-col gap-xxsmall min-width-0",
                        children: [(0, a.jsx)("p", {
                            className: "text-heading-small text-overflow-ellipsis margin-none",
                            children: f?.combinedName ?? ""
                        }), (0, a.jsx)("p", {
                            className: "text-body-medium content-default text-overflow-ellipsis margin-none",
                            children: f?.username ?? ""
                        })]
                    })]
                }), V.length && !u ? (0, a.jsx)("ul", {
                    className: "flex flex-row flex-wrap gap-medium justify-start items-center list-none margin-none padding-none",
                    children: V.map(e => {
                        let {
                            id: t,
                            iconName: n,
                            label: r
                        } = e;
                        return (0, a.jsxs)("li", {
                            className: "inline-flex max-width-full flex-row items-center gap-xsmall",
                            children: [(0, a.jsx)(C.Icon, {
                                name: n,
                                size: "XSmall",
                                className: "content-default shrink-0"
                            }), (0, a.jsx)("span", {
                                className: "text-body-medium content-default min-width-0",
                                children: r
                            })]
                        }, t)
                    })
                }) : null]
            })
        },
        ef = e => {
            let {
                open: t,
                onClose: n,
                userId: r,
                linkTokens: i,
                onComplete: s,
                modalVariant: o,
                trustedFriendAction: c,
                setToastMessage: u
            } = e, {
                translate: d
            } = (0, w.useTranslation)(), {
                buttonConfig: m,
                performPrimaryAction: g
            } = function(e) {
                let {
                    userId: t,
                    linkTokens: n,
                    trustedFriendAction: a,
                    onClose: r,
                    setToastMessage: i,
                    onComplete: s
                } = e, {
                    translate: o
                } = (0, w.useTranslation)(), c = (0, K.useQueryClient)(), {
                    startAccessManagementUpsell: u,
                    useUserNames: d
                } = $(), m = d(t), g = (0, l.useMemo)(() => (function(e) {
                    if (!e || !(e in k)) return;
                    let t = Q[e];
                    return {
                        primary: t.primary,
                        secondary: t.secondary,
                        handler: t.handler
                    }
                })(a), [a]), p = (0, l.useCallback)(async () => {
                    if (!g) return;
                    let {
                        handler: e
                    } = g, a = m?.username ?? "", l = async () => {
                        await c.invalidateQueries({
                            queryKey: ["trustedFriendStatus", t]
                        }), await c.invalidateQueries({
                            queryKey: N(t, n)
                        })
                    }, d = async () => {
                        if (!n?.length) throw Error("useGetTrustedFriendsModalButtons: linkTokens required for link accept flow");
                        await ei(t, n), await es(t, n)
                    }, p = async () => {
                        await eu(eo(t).then(e => {
                            let {
                                link: t
                            } = e;
                            return t
                        })), i(o(R.trustedFriendLinkCopied)), await l(), await s?.(), r(!0)
                    }, b = async () => {
                        i(o(R.trustedFriendRequestSent)), await l(), await s?.(), r(!0)
                    }, h = async () => {
                        i(o(R.acceptedTrustedFriend, {
                            username: a
                        })), await l(), await s?.(), r(!0)
                    }, A = async e => {
                        switch (e) {
                            case P:
                                await s?.(), r(!0);
                                break;
                            case U:
                                await el(t), await b();
                                break;
                            case J:
                                await er(t), await h();
                                break;
                            case D:
                                await d(), await h();
                                break;
                            case z:
                                r(!1), await ed(u, t), await s?.();
                                break;
                            case M:
                                r(!1), await d(), await ed(u, t), await s?.();
                                break;
                            case H:
                                await p()
                        }
                    };
                    try {
                        i(null), await A(e)
                    } catch {
                        i(o(R.genericError))
                    }
                }, [t, n, o, r, m, i, c, s, g, u]);
                return {
                    buttonConfig: g,
                    performPrimaryAction: p
                }
            }({
                userId: r,
                linkTokens: i,
                trustedFriendAction: c,
                onClose: n,
                setToastMessage: u,
                onComplete: s
            }), p = (0, l.useCallback)(e => {
                e || n(!1)
            }, [n]), b = (0, l.useMemo)(() => O[o], [o]), h = (0, l.useCallback)(() => {
                m?.primary.isDisabled || g().catch(() => void 0)
            }, [m, g]);
            return (0, a.jsx)(v.Dialog, {
                open: t,
                onOpenChange: p,
                size: "Medium",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: "Close",
                children: (0, a.jsxs)(v.DialogContent, {
                    children: [(0, a.jsxs)(v.DialogBody, {
                        className: "flex flex-col gap-medium",
                        children: [(0, a.jsx)(v.DialogTitle, {
                            className: "text-heading-small margin-none",
                            children: d(b.title)
                        }), (0, a.jsxs)("div", {
                            className: "text-body-medium content-default flex flex-col gap-xsmall",
                            children: [d(b.description), (0, a.jsx)("a", {
                                href: "https://help.roblox.com/hc/articles/37725513985812",
                                target: "_blank",
                                rel: "noreferrer",
                                className: "trusted-friends-modal-learn-more-link text-body-medium content-default",
                                children: d(R.learnMore)
                            })]
                        }), (0, a.jsx)(eA, {
                            userId: r
                        })]
                    }), (0, a.jsx)(v.DialogFooter, {
                        className: "flex flex-col gap-small",
                        children: (0, a.jsxs)("div", {
                            className: "flex width-full min-width-0 flex-row gap-small items-center",
                            children: [(0, a.jsx)(y.Button, {
                                variant: "Emphasis",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                isDisabled: m?.primary.isDisabled === !0,
                                onClick: h,
                                children: (0, a.jsxs)("span", {
                                    className: "flex width-full min-width-0 flex-row items-center justify-center gap-small",
                                    children: [m?.primary.showVpcIcon ? (0, a.jsx)(C.Icon, {
                                        name: "icon-regular-lock-closed",
                                        size: "Medium",
                                        className: "flex shrink-0 items-center justify-center",
                                        "aria-hidden": !0
                                    }) : null, (0, a.jsx)("span", {
                                        className: "min-width-0",
                                        children: d(m?.primary.textKey ?? "")
                                    })]
                                })
                            }), m?.secondary ? (0, a.jsx)(y.Button, {
                                variant: "Standard",
                                size: "Medium",
                                className: "fill min-width-0 flex-1 basis-0",
                                onClick: () => {
                                    n(!1)
                                },
                                children: d(m.secondary.textKey)
                            }) : null]
                        })
                    })]
                })
            })
        },
        ey = e => {
            let {
                open: t,
                onClose: n,
                userId: r,
                linkTokens: i,
                onComplete: o
            } = e, {
                translate: c
            } = (0, w.useTranslation)(), {
                startAccessManagementUpsell: u
            } = $(), {
                data: d,
                isFetched: m,
                refetch: g
            } = (0, s.useQuery)({
                queryKey: N(r, i),
                queryFn: () => ec(r, {
                    friendRequestToken: i
                }),
                enabled: t,
                refetchOnMount: !1,
                refetchOnWindowFocus: !1,
                refetchOnReconnect: !1
            }), [p, b] = (0, l.useState)(null), h = (0, l.useCallback)(() => {
                b(null)
            }, []), A = (0, l.useMemo)(() => t && m ? d && d in k ? k[d] : "invalid" : "pending", [t, m, d]), f = (0, l.useCallback)(async () => {
                try {
                    await u({
                        featureName: "TriggerAgeCheckUpsellIncludingVPC",
                        namespace: "core_content/CoreContent",
                        isAsyncCall: !1,
                        usePrologue: !0,
                        featureSpecificData: {
                            context: "trusted-friends-modal"
                        }
                    }) ? g().catch(() => void 0) : n(!1)
                } catch {
                    n(!1)
                }
            }, [n, g, u]);
            (0, l.useEffect)(() => {
                if ("pending" !== A) {
                    if ("UnlockTrustedFriendByFAE" === d) return void f().catch(() => void 0);
                    "invalid" === A && (b(c(R.genericError)), n(!1))
                }
            }, [A, d, c, n, f]);
            let y = !(!t || "pending" === A || "invalid" === A);
            return (0, a.jsxs)(l.default.Fragment, {
                children: [p ? (0, a.jsx)(Z.Snackbar, {
                    title: p,
                    onClose: h,
                    shouldAutoDismiss: !0
                }) : null, y && (0, a.jsx)(ef, {
                    open: t,
                    onClose: n,
                    userId: r,
                    linkTokens: i,
                    onComplete: o,
                    modalVariant: A,
                    trustedFriendAction: d,
                    setToastMessage: b
                })]
            })
        };
    var ev = e.i(266712),
        eC = e.i(44170),
        eZ = e.i(145420),
        ew = e.i(175067),
        eN = e.i(460987),
        eV = e.i(100266),
        ex = e.i(355448),
        eS = e.i(958663),
        eE = e.i(341332),
        eI = e.i(778579),
        eB = e.i(817396),
        eX = e.i(82927),
        eG = e.i(347330),
        eW = e.i(423517),
        eT = e.i(257771);
    let eR = "Notifications.StreamCTA";
    var eF = e.i(270784),
        eL = e.i(889375);
    let ej = o.object({
            experimentName: o.nullish(o.string()),
            experimentVariant: o.nullish(o.string()),
            primaryUnit: o.nullish(o.string()),
            primaryUnitValue: o.nullish(o.union([o.number(), o.string()])),
            parameters: o.nullish(o.record(o.string(), o.unknown())),
            isAudienceSpecified: o.nullish(o.boolean()),
            isAudienceMember: o.nullish(o.boolean()),
            segment: o.nullish(o.number()),
            holdoutGroupExperimentName: o.nullish(o.string())
        }),
        eY = o.object({
            projectId: o.literal(1),
            version: o.nullish(o.number()),
            userAgent: o.nullish(o.string()),
            platformType: o.nullish(o.string()),
            platformTypeId: o.nullish(o.number()),
            layers: o.object({
                [eR]: o.optional(ej)
            })
        }),
        ek = async e => {
            let t = (0, A.parseInt)(e);
            if (null == t) return;
            let n = await c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                    layers: {
                        [eR]: {}
                    }
                }, eY, {
                    credentials: "include"
                }).getOrThrow(),
                a = ((e, t) => {
                    let n = e?.parameters?.FFlagStreamNotifCTARevamp;
                    if ("boolean" == typeof n && e?.experimentName === "Notifications.StreamCTA.Experiment" && e.experimentVariant && e.primaryUnit?.toLowerCase() === "userid" && (e.primaryUnitValue === t || e.primaryUnitValue === Number(t))) return n
                })(n.layers[eR], e);
            if (void 0 !== a) return {
                treatment: a,
                logExposure: () => {
                    (0, eL.sendEvent)(eW.EXPOSED_EVENT_NAME, eW.EXPERIMENTATION_TARGET_NAME, (0, eT.buildLayerExposureEvent)(n, eR, t, (0, eF.getBrowserTrackerId)() || "0"))
                }
            }
        }, eP = {
            subscribe: (e, t, n) => {
                let a, r = !0;
                return (0, b.getRealtimeClient)().then(l => {
                    if (r) {
                        if (null == l) return void n?.(Error("The realtime client did not load"));
                        l.Subscribe(e, t), a = () => {
                            l.Unsubscribe(e, t)
                        }
                    }
                }), () => {
                    r = !1, a?.()
                }
            },
            subscribeToConnectionEvents: (e, t, n, a) => (0, b.getRealtimeClient)().then(r => {
                if (null == r) return Promise.reject(Error("The realtime client did not load"));
                r.SubscribeToConnectionEvents(e, t, n, a)
            })
        }, eU = {
            avatarHeadshot: "AvatarHeadShot",
            gameIcon: "GameIcon",
            groupIcon: "GroupIcon",
            assetThumbnail: "Asset",
            bundleThumbnail: "BundleThumbnail",
            gamePassIcon: "GamePass"
        }, eJ = ["names.combinedName", "names.username"], eD = {
            startAccessManagementUpsell: e => (0, ev.startAccessManagementUpsell)(e),
            AvatarHeadshot: e => {
                let {
                    userId: t,
                    className: n
                } = e;
                return (0, a.jsx)(m.Thumbnail2d, {
                    type: "AvatarHeadShot",
                    size: "48x48",
                    format: "webp",
                    targetId: t,
                    containerClassName: n,
                    includeProfileFrame: !0
                })
            },
            useUserNames: e => (0, eV.useUserProfiles)([e], eJ).data[e]?.names ?? void 0
        }, ez = (e, t) => c.postUntyped(d.Url.parse(e).getOrThrow(), t, {
            credentials: "include"
        }).getOrThrow().then(e => ({
            data: e
        })), eM = (e, t) => c.get(d.Url.parse(`${ee.default.gamesApi}${e}`).getOrThrow(), t, {
            credentials: "include"
        }), e_ = e => {
            let t = (0, ew.getGameLauncher)();
            return null != t && (t.joinMultiplayerGame((0, eN.withJoinAttemptId)({
                placeId: e,
                isPlayTogetherGame: !1
            })), !0)
        }, eH = (0, ex.createDeepLinkNavigator)({
            getDeviceMeta: () => (0, eE.getDeviceMeta)(),
            get navigateToHybridFeature() {
                let e = window.Roblox?.Hybrid?.Navigation;
                return e ? t => {
                    e.navigateToFeature(t, () => !0)
                } : void 0
            },
            sendEvent: (e, t, n) => {
                (0, eI.sendEventWithTarget)(e, t, n)
            },
            fireCounter: e => {
                (0, eZ.fireEvent)(e)
            },
            resolveShareLinks: (e, t) => ez(`${ee.default.shareLinksApi}/v1/resolve-link`, {
                linkId: e,
                linkType: t
            }),
            resolveShareLinksV2: e => ez(`${ee.default.shareLinksApiV2}/v2/resolve`, {
                linkId: e
            }),
            getPlaceIdFromUniverseId: e => eM(`/v1/games?universeIds[]=${e}`, o.object({
                data: o.array(o.object({
                    rootPlaceId: o.optional(o.number())
                }))
            })).andThen(t => {
                let {
                    data: n
                } = t, a = n[0]?.rootPlaceId;
                return a ? (0, h.ok)(a) : (0, h.err)(Error(`Root place ID not found for universe ID: ${e}`))
            }).getOrThrow(),
            getUniverseIdFromPlaceId: e => eM(`/v1/games/multiget-place-details?placeIds=${String((0,A.parseInt)(e))}`, o.array(o.object({
                universeId: o.optional(o.number())
            }))).andThen(t => {
                let n = t[0]?.universeId;
                return n ? (0, h.ok)(n) : (0, h.err)(Error(`Universe ID not found for place ID: ${e}`))
            }).getOrThrow(),
            launchGame: function() {
                let e;
                for (var t = arguments.length, n = Array(t), a = 0; a < t; a++) n[a] = arguments[a];
                let [r, l] = n, i = (0, ew.getGameLauncher)();
                if (null == i) return;
                let s = (0, f.generateRandomUuid)(),
                    o = l.gamePlayIntentEventCtx,
                    c = {
                        ...l.properties,
                        joinAttemptId: s
                    },
                    {
                        rootPlaceId: u,
                        placeId: d,
                        gameInstanceId: m,
                        playerId: g,
                        joinData: p,
                        privateServerLinkCode: b,
                        referredByPlayerId: h
                    } = r;
                if (null == d) return;
                let A = (e, t) => {
                    (0, eI.sendEventWithTarget)(l.eventName, l.ctx, {
                        ...c,
                        ...e
                    }), (0, eI.sendGamePlayEvent)(o, t, void 0, s)
                };
                return d === u && m ? (A({
                    gameInstanceId: m
                }, u), e = i.joinGameInstance((0, eN.withJoinAttemptId)({
                    placeId: d,
                    gameId: m,
                    isPlayTogetherGame: !0,
                    referredByPlayerId: h
                }, s, o))) : u && g ? (A({
                    playerId: g
                }, u), e = i.followPlayerIntoGame((0, eN.withJoinAttemptId)({
                    userId: g
                }, s, o))) : b ? (A({}, d), e = i.joinPrivateGame((0, eN.withJoinAttemptId)({
                    placeId: d,
                    accessCode: null,
                    linkCode: b
                }, s, o))) : (A({}, d), e = i.joinMultiplayerGame((0, eN.withJoinAttemptId)({
                    placeId: d,
                    launchData: p?.launchData,
                    eventId: p?.eventId,
                    isPlayTogetherGame: !1,
                    referredByPlayerId: h
                }, s, o))), e
            },
            joinMultiplayerGame: e_,
            startGameWithDeepLinkUrl: (e, t) => {
                let n = (0, ew.getGameLauncher)();
                return null != n && (n.startGameWithDeepLinkUrl(e, t), !0)
            },
            startDeepLinkFlow: e => {
                let t = (0, ew.getGameLauncher)();
                return null != t && (t.startDeepLinkFlow(e), !0)
            },
            openStudio: e => {
                let {
                    placeId: t,
                    universeId: n,
                    startTeamTest: a,
                    instanceId: r,
                    annotationId: l
                } = e, i = (0, ew.getGameLauncher)();
                return !!t && !!n && null != i && (i.editGameInStudio({
                    placeId: t,
                    universeId: n,
                    startTeamTest: a,
                    instanceId: r,
                    annotationId: l
                }), !0)
            },
            startAccessManagementUpsell: e => (0, ev.startAccessManagementUpsell)(e),
            startChat: e => {
                (0, eE.getDeviceMeta)().isInApp ? window.location.href = `roblox://navigation/chat?userId=${e}&entryPoint=AppShellWebView` : document.dispatchEvent(new CustomEvent("Roblox.Chat.StartChat", {
                    detail: {
                        userId: (0, A.parseInt)(e)
                    }
                })), (0, eI.sendEventWithTarget)("startChatByUser", "click", {
                    userId: e
                })
            },
            getQueryParam: e => (0, eX.getQueryParam)(e),
            getHelpDeskUrl: (e, t) => (0, eB.getHelpDeskUrl)(e, t)
        });
    (0, eS.setDeepLinkNavigator)(eH);
    let {
        navigateToDeepLink: eQ
    } = eH, eO = e => c.getUntyped((0, g.getPageBaseUrls)().apiGateway.withPath(`/guac-v2/v1/bundles/${e}`), {
        credentials: "include"
    }).getOrThrow(), eK = {
        Thumbnail: e => {
            let {
                type: t,
                targetId: n,
                containerClass: r,
                includeProfileFrame: l
            } = e;
            return (0, a.jsx)(m.Thumbnail2d, {
                type: eU[t],
                size: "150x150",
                format: "webp",
                targetId: n,
                containerClassName: r,
                includeProfileFrame: l
            })
        },
        getLocale: () => (0, p.getLocale)(),
        formatFullDate: e => {
            let t = (0, p.getLocale)(),
                n = new Intl.DateTimeFormat(t, {
                    year: "numeric",
                    month: "short",
                    day: "numeric"
                }),
                a = new Intl.DateTimeFormat(t, {
                    hour: "numeric",
                    minute: "numeric"
                });
            return `${n.format(e)} | ${a.format(e)}`
        },
        get joinMultiplayerGame() {
            return null == (0, ew.getGameLauncher)() ? null : e_
        },
        parseDeepLink: e => (0, ex.parseDeepLink)(e),
        navigateToDeepLink: e => eQ(e),
        getReportAbuseConfig: () => eO("report-abuse-ui"),
        callGuacBehaviour: eO,
        getDeviceMeta: () => (0, eE.getDeviceMeta)(),
        getCurrentUserId: () => String((0, eG.getCurrentUser)()?.id ?? ""),
        getStreamCtaAssignment: ek,
        hashStringWithSha256: e => (0, eC.hashStringWithSha256)(e),
        TrustedFriendsModal: e => {
            let {
                userId: t,
                linkTokens: n,
                onClose: r
            } = e;
            return (0, a.jsx)(q.Provider, {
                value: eD,
                children: (0, a.jsx)(ey, {
                    open: !0,
                    userId: t,
                    linkTokens: n,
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
    var eq = e.i(981498),
        e$ = e.i(792519);
    let e0 = "User.Communication.Inbox",
        e2 = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                experimentName: o.optional(o.string())
            }))
        }),
        e5 = !1,
        e1 = async () => {
            if (e5) return;
            e5 = !0;
            let e = await c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [e0]: {}
                }
            }, e2, {
                credentials: "include"
            });
            if (e.isErr()) {
                e5 = !1;
                return
            }
            if (!e.value.layers[e0]?.experimentName) return;
            let t = (0, eG.getCurrentUser)()?.id;
            (0, eL.sendEvent)(eW.EXPOSED_EVENT_NAME, eW.EXPERIMENTATION_TARGET_NAME, (0, eT.buildLayerExposureEvent)(e.value, e0, null == t ? 0 : (0, e$.userIdToNumber)(t), (0, eF.getBrowserTrackerId)() || "0"))
        }, e3 = "Website.Navigation", e9 = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                experimentName: o.optional(o.string())
            }))
        }), e8 = !1, e4 = async () => {
            if (!e8) {
                e8 = !0;
                try {
                    let e = await c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                        layers: {
                            [e3]: {}
                        }
                    }, e9, {
                        credentials: "include"
                    }).getOrThrow();
                    if (!e.layers[e3]?.experimentName) return;
                    let t = (0, eG.getCurrentUser)()?.id;
                    (0, eL.sendEvent)(eW.EXPOSED_EVENT_NAME, eW.EXPERIMENTATION_TARGET_NAME, (0, eT.buildLayerExposureEvent)(e, e3, null == t ? 0 : (0, e$.userIdToNumber)(t), (0, eF.getBrowserTrackerId)() || "0"))
                } catch {
                    e8 = !1
                }
            }
        }, e7 = "Website.DownloadFunnel", e6 = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                experimentName: o.optional(o.string())
            }))
        }), te = !1, tt = async () => {
            if (te) return;
            te = !0;
            let e = await c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [e7]: {}
                }
            }, e6, {
                credentials: "include"
            });
            if (e.isErr()) {
                te = !1;
                return
            }
            if (!e.value.layers[e7]?.experimentName) return;
            let t = (0, eG.getCurrentUser)()?.id;
            (0, eL.sendEvent)(eW.EXPOSED_EVENT_NAME, eW.EXPERIMENTATION_TARGET_NAME, (0, eT.buildLayerExposureEvent)(e.value, e7, null == t ? 0 : (0, e$.userIdToNumber)(t), (0, eF.getBrowserTrackerId)() || "0"))
        }, tn = "Website.TopSearchResultsPage.Exposure", ta = o.looseObject({
            layers: o.record(o.string(), o.looseObject({
                parameters: o.nullish(o.record(o.string(), o.unknown()))
            }))
        }), tr = !1, tl = async () => {
            if (tr) return;
            tr = !0;
            let e = await c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
                layers: {
                    [tn]: {}
                }
            }, ta, {
                credentials: "include"
            });
            if (e.isErr()) {
                tr = !1;
                return
            }
            let t = e.value.layers[tn]?.parameters;
            if (null == t || !("shouldShowTopResults" in t)) return;
            let n = (0, eG.getCurrentUser)()?.id;
            (0, eL.sendEvent)(eW.EXPOSED_EVENT_NAME, eW.EXPERIMENTATION_TARGET_NAME, (0, eT.buildLayerExposureEvent)(e.value, tn, null == n ? 0 : (0, e$.userIdToNumber)(n), (0, eF.getBrowserTrackerId)() || "0"))
        }, ti = o.object({
            plusIdentityBadgeEnabled: o.optional(o.boolean())
        }), ts = {
            queryKey: ["guac/web-plus-identity-badge"],
            queryFn: () => c.get((0, g.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/web-plus-identity-badge"), ti, {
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
    var to = e.i(115718);
    let tc = (0, r.default)(() => e.A(957562).then(e => ((0, eq.trackAppShellCounter)("NavLoad", {
            outcome: "loaded"
        }), e), e => {
            throw (0, eq.trackAppShellCounter)("NavLoad", {
                outcome: "failed"
            }), e
        }), {
            loadableGenerated: {
                modules: [379068]
            },
            loading: () => (0, a.jsx)("div", {
                className: "nav-header-offset",
                "aria-hidden": "true"
            })
        }),
        tu = o.object({
            isVNGComplianceEnabled: o.optional(o.boolean())
        }),
        td = () => c.get((0, g.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/intl-auth-compliance"), tu, {
            credentials: "include"
        }).getOrThrow(),
        tm = o.object({
            notificationsCanAccessStream: o.optional(o.boolean())
        }),
        tg = () => c.get((0, g.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/navigation-header-ui"), tm, {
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
        tp = o.object({
            count: o.number()
        }),
        tb = (e, t) => c.get(d.Url.parse(`https://${e}.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(t), tp, {
            credentials: "include"
        }).map(e => {
            let {
                count: t
            } = e;
            return t
        }).getOrThrow(),
        th = () => tb("friends", "/v1/user/friend-requests/count"),
        tA = () => tb("privatemessages", "/v1/messages/unread/count"),
        tf = () => tb("trades", "/v1/trades/inbound/count"),
        ty = e => c.get(d.Url.parse(`https://economy.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}/currency`), o.object({
            robux: o.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        tv = ["control", "hideCreditAndRobux", "showCreditAndRobux"],
        tC = o.object({
            creditDisplayConfig: o.nullable(o.string()),
            creditBalance: o.nullable(o.number()),
            currencyCode: o.nullable(o.string())
        }),
        tZ = () => c.get((0, g.getPageBaseUrls)().apiGateway.withPath("/credit-balance/v1/get-credit-balance-for-navigation"), tC, {
            credentials: "include"
        }).map(e => {
            let {
                creditDisplayConfig: t,
                ...n
            } = e;
            return {
                ...n,
                creditDisplayConfig: tv.find(e => e === t) ?? null
            }
        }).getOrThrow(),
        tw = () => c.get((0, g.getPageBaseUrls)().apiGateway.withPath("/robuxbadge/v1/robuxbadge"), o.object({
            is_virtual_item_available: o.boolean(),
            active_virtual_item_start_time_seconds_utc: o.number()
        }), {
            credentials: "include"
        }).getOrThrow(),
        tN = () => c.postUntyped((0, g.getPageBaseUrls)().authApi.withPath("/v2/logout"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(),
        tV = "Accounts.AccountSwitcher",
        tx = "Website.LogoutUpsell",
        tS = o.object({
            layers: o.object({
                [tV]: o.object({
                    parameters: o.object({
                        isAccountSwitcherEnabled: o.optional(o.unknown())
                    })
                })
            })
        }),
        tE = o.object({
            layers: o.object({
                [tx]: o.object({
                    parameters: o.object({
                        IsPromptsServiceEnabled: o.optional(o.unknown())
                    })
                })
            })
        }),
        tI = () => t ??= c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [tV]: {}
            }
        }, tS, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[tV].parameters.isAccountSwitcherEnabled
        }).getOrDefault(!1),
        tB = () => c.post((0, g.getPageBaseUrls)().apiGateway.withPath("/product-experimentation-platform/v1/projects/1/values"), {
            layers: {
                [tx]: {}
            }
        }, tE, {
            credentials: "include"
        }).map(e => {
            let {
                layers: t
            } = e;
            return !0 === t[tx].parameters.IsPromptsServiceEnabled
        }).getOrDefault(!1),
        tX = o.object({
            IsEmailUpsellAtLogoutEnabled: o.optional(o.boolean())
        }),
        tG = o.object({
            emailAddress: o.optional(o.nullable(o.string()))
        }),
        tW = async () => {
            let e = await c.get((0, g.getPageBaseUrls)().authApi.withPath("/v2/metadata"), tX, {
                credentials: "include"
            }).getOrNull();
            if (e?.IsEmailUpsellAtLogoutEnabled !== !0) return !1;
            let t = await c.get(d.Url.parse(`https://accountsettings.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath("/v1/email"), tG, {
                credentials: "include"
            }).getOrNull();
            return null != t && !t.emailAddress
        }, tT = e => d.Url.parse(`https://notifications.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(e), tR = () => c.get(tT("/v2/stream-notifications/unread-count"), o.object({
            unreadNotifications: o.number()
        }), {
            credentials: "include"
        }).map(e => {
            let {
                unreadNotifications: t
            } = e;
            return t
        }).getOrThrow(), tF = () => c.postUntyped(tT("/v2/stream-notifications/clear-unread"), {}, {
            credentials: "include"
        }).map(() => void 0).getOrThrow(), tL = (e, t) => {
            let n, a = !0,
                r = () => {
                    t()
                };
            return (0, b.getRealtimeClient)().then(t => {
                a && null != t && (t.Subscribe(e, r), n = () => {
                    t.Unsubscribe(e, r)
                })
            }), () => {
                a = !1, n?.()
            }
        }, tj = o.object({
            displayName: o.string(),
            hasVerifiedBadge: o.boolean()
        }), tY = e => (0, s.useQuery)({
            queryKey: ["navigation-user", e],
            queryFn: () => c.get(d.Url.parse(`https://users.${(0,g.getPageBaseUrls)().rootDomain}`).getOrThrow().withPath(`/v1/users/${String(e)}`), tj, {
                credentials: "include"
            }).getOrThrow(),
            enabled: null != e,
            staleTime: 1 / 0
        }).data, tk = e => tY(e.id)?.displayName ?? e.displayName ?? "", tP = e => tY(e.id)?.hasVerifiedBadge ?? e.hasVerifiedBadge, tU = o.object({
            access: o.string()
        }), tJ = o.object({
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
        }), tz = new AbortController, tM = () => (tz.abort(), (tz = new AbortController).signal), t_ = e => c.get((0, g.getPageBaseUrls)().apiGateway.withPath(`/games-autocomplete/v1/get-suggestion/${encodeURIComponent(e.toLowerCase())}`), tJ, {
            credentials: "include",
            signal: tM()
        }).getOrThrow(), tH = (e, t, n, a, r) => {
            var l;
            let i, s;
            return c.get((r ? (0, g.getPageBaseUrls)().apiGateway : (0, g.getPageBaseUrls)().apiGatewayCdn).withPath("/autocomplete-avatar/v2/suggest").withSearchParams({
                prefix: e.toLowerCase(),
                limit: String(n),
                lang: t,
                q: a
            }), tD, {
                credentials: "include",
                signal: (l = tM(), i = new AbortController, s = setTimeout(() => {
                    i.abort(new DOMException("The request timed out.", "TimeoutError"))
                }, 5e3), l.addEventListener("abort", () => {
                    clearTimeout(s), i.abort(l.reason)
                }, {
                    once: !0
                }), i.signal)
            }).getOrThrow()
        }, tQ = e => e instanceof u.AbortError && "Abort" === e.cause.code, tO = e => {
            let {
                universeId: t,
                onLoad: n
            } = e;
            return (0, a.jsx)(m.Thumbnail2d, {
                targetId: t,
                type: "GameIcon",
                size: "150x150",
                format: "jpeg",
                containerClassName: "thumbnail-icon",
                onLoad: n
            })
        }, tK = e => {
            let {
                userId: t,
                altName: n,
                containerClass: r
            } = e;
            return (0, a.jsx)(m.Thumbnail2d, {
                targetId: t,
                type: "AvatarHeadShot",
                altName: n,
                containerClassName: r,
                includeProfileFrame: !0
            })
        }, tq = () => {
            let {
                data: e = !1
            } = (0, s.useQuery)(ts);
            return e
        };
    e.s(["default", 0, function(e) {
        let {
            user: t,
            location: n,
            isPlusMember: r,
            ageBadgeControl: o,
            showUncheckedBadge: u,
            pageName: d,
            isTopNavDownloadEnabled: m,
            isTopSearchResultsEnabled: b,
            serverHints: h
        } = e;
        return (0, a.jsx)(tc, {
            user: t,
            location: n,
            serverHints: h,
            ageBadgeControl: o,
            showUncheckedBadge: u,
            getIntAuthCompliancePolicy: td,
            getNavigationHeaderBehavior: tg,
            getFriendRequestCount: th,
            getMessageUnreadCount: tA,
            logLeftNavExposure: e4,
            logTopNavDownloadExposure: tt,
            logInboxNameExposure: e1,
            getTradeInboundCount: tf,
            getUserCurrency: ty,
            getCreditBalanceForNavigation: tZ,
            getRobuxBadge: tw,
            isTopNavDownloadEnabled: () => m,
            getIsTopSearchResultsEnabled: () => b,
            logTopSearchResultsExposure: tl,
            logout: tN,
            getAccountSwitcherEnabled: tI,
            getLogoutPromptsServiceEnabled: tB,
            shouldShowLegacyEmailUpsell: tW,
            getNotificationUnreadCount: tR,
            clearNotificationUnread: tF,
            subscribeRealTime: tL,
            AvatarHeadshot: tK,
            useLiveUserNameForDisplay: tk,
            useHasVerifiedBadge: tP,
            useStreamedValue: l.use,
            useIsPlusBadgeEnabled: tq,
            useIsPlusSubscriber: () => ((e, t) => {
                let {
                    data: n
                } = (0, s.useQuery)({
                    queryKey: ["plus-referrals", "viewer-subscription"],
                    enabled: e && !t,
                    queryFn: () => c.get((0, g.getPageBaseUrls)().apiGateway.withPath("/access-management/v1/upsell-feature-access").withSearchParams({
                        featureName: "IsRobloxPlusSubscribed",
                        namespace: "subscriptions/PlusSubscription"
                    }), tU, {
                        credentials: "include"
                    }).map(e => {
                        let {
                            access: t
                        } = e;
                        return "Granted" === t
                    }).getOrThrow(),
                    staleTime: 1 / 0
                });
                return t || !0 === n
            })(null != t, r),
            getGamesAutocompleteSuggestions: t_,
            getAvatarAutocompleteSuggestions: tH,
            isSearchRequestCancelled: tQ,
            getInternalPageName: () => d,
            getLocale: p.getLocale,
            GameIconThumbnail: tO,
            notificationStreamTransport: eP,
            notificationStreamHost: eK,
            captureNotificationStreamError: (e, t) => {
                (0, i.captureException)(e, t)
            },
            searchLanding: to.searchLandingCapability
        })
    }], 776771)
}, 767970, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(360702),
        a = e.i(883355),
        r = e.i(418568);
    let l = n.AsyncResult.fn(async e => {
        if (!0 !== navigator.globalPrivacyControl) return (0, n.ok)(null);
        let {
            gpcVersion: t,
            cooldownPeriodInMs: l,
            cooldownPeriodFuzzyInMs: i
        } = await (0, r.getGlobalPrivacyControlPolicy)().getOrDefault({
            gpcVersion: 0,
            cooldownPeriodInMs: 864e5,
            cooldownPeriodFuzzyInMs: 864e5
        }), s = a.getItem("globalPrivacyControl");
        if (s?.version === 0)
            if (s.data.gpcVersion === t) {
                let t = s.data.nextSync[e];
                if (null != t && Date.now() < t) return (0, n.ok)(null)
            } else s.data.nextSync = {};
        return (0, r.postGlobalPrivacyControl)().andThen(() => {
            if (null != s && 0 !== s.version) return (0, n.err)(new a.LocalStorageWriteError({
                code: "PageRefreshNeeded"
            }));
            let r = Date.now(),
                o = s?.data.nextSync ?? {};
            o[e] = r + l + Math.floor(Math.random() * i);
            let c = Object.entries(o).filter(e => {
                let [, t] = e;
                return r < t
            });
            c.length > 100 && (c = c.sort((e, t) => e[1] - t[1]).slice(-100));
            let u = {
                gpcVersion: t,
                nextSync: Object.fromEntries(c)
            };
            return a.setItem("globalPrivacyControl", {
                version: 0,
                data: u
            })
        })
    });
    e.s(["default", 0, function(e) {
        let {
            userId: n
        } = e;
        return (0, t.useEffect)(() => {
            l(n)
        }, [n]), null
    }], 767970)
}, 916089, e => {
    "use strict";
    var t = e.i(809804);
    let n = (0, e.i(865581).default)(() => e.A(705367), {
        loadableGenerated: {
            modules: [618391]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, t.jsx)(n, {})
    }])
}, 207963, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(865581),
        r = e.i(432464),
        l = e.i(382412);
    let i = (0, a.default)(() => e.A(123968), {
        loadableGenerated: {
            modules: [83371]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function(e) {
        let {
            username: a,
            isUserUnder13: s
        } = e;
        return (0, t.jsx)(r.ErrorBoundary, {
            children: (0, t.jsx)(n.Suspense, {
                fallback: null,
                children: (0, t.jsx)(l.AwaitFullMessages, {
                    children: (0, t.jsx)(i, {
                        username: a,
                        isUserUnder13: s
                    })
                })
            })
        })
    }])
}, 696717, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(865581),
        a = e.i(432464);
    let r = (0, n.default)(() => e.A(780837), {
        loadableGenerated: {
            modules: [815582]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, t.jsx)(a.ErrorBoundary, {
            children: (0, t.jsx)(r, {})
        })
    }])
}, 879809, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(865581),
        r = e.i(165188),
        l = e.i(357355),
        i = e.i(270784),
        s = e.i(460987),
        o = e.i(200643),
        c = e.i(175067),
        u = e.i(245837),
        d = e.i(621899),
        m = e.i(333982),
        g = e.i(655241),
        p = e.i(928884),
        b = e.i(358239),
        h = e.i(401994),
        A = e.i(669742);
    let f = null,
        y = (e, t) => {
            try {
                let n;
                if (null == l.window) return;
                let a = (0, i.getGuestId)(),
                    r = (0, i.getSessionId)();
                (f ??= new d.Tracker(new d.Configuration({
                    baseUrl: `https://ecsv2.${u.default.domain}/www`
                }))).sendEventViaFetch({
                    target: "www",
                    localTime: new Date,
                    eventType: e,
                    context: "installStatus",
                    ...!1 === a ? {} : {
                        guestId: a
                    },
                    ...!1 === r ? {} : {
                        sessionId: r
                    },
                    additionalProperties: (e => {
                        try {
                            let {
                                operatingSystem: t,
                                deviceType: n
                            } = (0, b.getDeviceClient)();
                            return {
                                ...e,
                                os: t,
                                deviceType: n
                            }
                        } catch {
                            return e
                        }
                    })((n = (0, i.getBrowserTrackerId)(), !1 === n ? t : {
                        ...t,
                        btid: n
                    }))
                }).catch(() => void 0)
            } catch {}
        },
        v = e => {
            let {
                generation: t,
                joinAttemptId: n
            } = e;
            return {
                ...null == t ? {} : {
                    generation: t
                },
                ...null == n ? {} : {
                    joinAttemptId: n
                }
            }
        },
        C = null;
    var Z = e.i(519003),
        w = e.i(981498),
        N = e.i(57099);
    let V = e => {
        let t, n = (t = l.window, t?.Roblox?.Hybrid?.Game),
            a = n?.launchGame;
        return null == a ? null : new Promise(t => {
            a.call(n, e, () => {
                t()
            })
        })
    };
    e.i(350223);
    var x = e.i(874296);
    e.i(723941), x.object({
        RobloxLocale: x.nullable(x.string()),
        GameLocale: x.nullable(x.string()),
        IsDuarAutoOptInEnabled: x.boolean(),
        IsDuarOptOutDisabled: x.boolean()
    });
    let S = (0, a.default)(() => e.A(593401), {
            loadableGenerated: {
                modules: [518661]
            },
            ssr: !1
        }),
        E = (0, a.default)(() => e.A(715216), {
            loadableGenerated: {
                modules: [142742]
            },
            ssr: !1
        }),
        I = (0, a.default)(() => e.A(932954), {
            loadableGenerated: {
                modules: [233080]
            },
            ssr: !1
        }),
        B = e => (0, Z.getPageBaseUrls)().wwwRoblox.withPath(e).toString();
    e.s(["default", 0, function(e) {
        let {
            settings: a,
            userId: u,
            osName: d,
            isInApp: b
        } = e, [f, Z] = (0, n.useState)(null), [x, X] = (0, n.useState)(!1), [G, W] = (0, n.useState)(!1), T = (0, n.useRef)(null), R = (0, n.useRef)(null);
        (0, n.useEffect)(() => {
            let e, t, n, r, l = (C?.(), e = (0, g.createAppShellTracker)(p.observabilityRegistry, (0, m.createFireTelemetryCounter)(p.observabilityRegistry.featureName), "nextjs"), t = {
                    onClick: t => {
                        let n;
                        y("installPredictionAtClick", {
                            ...{
                                state: (n = t.prediction).state,
                                ...null == n.updatedAt ? {} : {
                                    ageSeconds: Math.max(0, Math.floor(Date.now() / 1e3) - n.updatedAt)
                                }
                            },
                            routed: t.routed,
                            surface: t.surface,
                            launchType: t.launchType,
                            ...v(t)
                        }), "startGame" === t.launchType && e("InstallPrediction", {
                            state: t.prediction.state
                        })
                    },
                    onOutcome: t => {
                        y("appLaunchOutcome", {
                            outcome: t.outcome,
                            ...null == t.noLabelReason ? {} : {
                                reason: t.noLabelReason
                            },
                            ...null == t.firstStatus ? {} : {
                                firstStatus: t.firstStatus
                            },
                            ...null == t.msToStatus ? {} : {
                                msToStatus: t.msToStatus
                            },
                            ...null == t.predictionAtClick ? {} : {
                                predictionAtClick: t.predictionAtClick
                            },
                            focusSignal: t.focusSignal,
                            ...null == t.firstBlurMs ? {} : {
                                firstBlurMs: t.firstBlurMs
                            },
                            ...null == t.focusBackMs ? {} : {
                                focusBackMs: t.focusBackMs
                            },
                            ...null == t.secondBlurMs ? {} : {
                                secondBlurMs: t.secondBlurMs
                            },
                            ...v(t)
                        }), e("InstallObservation", {
                            outcome: t.outcome,
                            reason: t.noLabelReason ?? "none",
                            state: t.predictionAtClick ?? "unknown"
                        })
                    },
                    onAppRunningCheck: t => {
                        y("appRunningCheck", {
                            ...t
                        }), e("AppRunningCheck", {
                            result: t.result
                        })
                    },
                    onFallbackDialogAction: e => {
                        y("fallbackDialogAction", {
                            action: e.action,
                            ...v(e)
                        })
                    },
                    onWritten: t => {
                        e("InstallWrite", {
                            to: t.to
                        }), t.from !== t.to && y("installPredictionChanged", {
                            from: t.from,
                            to: t.to,
                            cause: t.cause,
                            persisted: t.persisted,
                            ...v(t)
                        })
                    }
                }, (0, A.setInstallStatusTelemetry)(t), n = (0, h.onInstallPredictionWritten)(t.onWritten), C = r = () => {
                    C === r && (C = null, n(), (0, A.setInstallStatusTelemetry)(null))
                }, r),
                o = {
                    placeLauncherUrl: B("/Game/PlaceLauncher.ashx"),
                    robloxLocale: a.RobloxLocale ?? "",
                    gameLocale: a.GameLocale ?? "",
                    isDuarAutoOptInEnabled: a.IsDuarAutoOptInEnabled,
                    isDuarOptOutDisabled: a.IsDuarOptOutDisabled
                },
                f = (0, s.createGameLauncher)({
                    getConfig: () => o,
                    getBrowserTrackerId: i.getBrowserTrackerId,
                    isAuthenticated: () => null != u,
                    getUserId: () => u,
                    onEvent: (e, t) => {
                        "startClientAttempted" === e && (0, w.trackAppShellCounter)("GameLaunch", {
                            outcome: "attempted"
                        }), (0, N.logGameLaunchEvent)(d, e, t)
                    },
                    onLaunchStarted: (e, t) => {
                        Z({
                            params: e,
                            launch: t
                        })
                    },
                    onLaunchSucceeded: () => {
                        (0, w.trackAppShellCounter)("GameLaunch", {
                            outcome: "succeeded"
                        })
                    },
                    onLaunchFailed: e => {
                        (0, w.trackAppShellCounter)("GameLaunch", {
                            outcome: "failed"
                        }), console.error(e), X(!0)
                    },
                    onGuestLaunch: () => {
                        W(!0)
                    },
                    ...b ? {
                        launchInApp: V
                    } : {}
                });
            return T.current = f, (0, c.setGameLauncher)(f), () => {
                T.current = null, (0, c.setGameLauncher)(null), l()
            }
        }, [a, u, d, b]);
        let F = async e => {
            null != e.placeId && l.window?.localStorage.removeItem("ref_info"), T.current?.beginInstall(e);
            let t = R.current;
            if (null == t || null == l.window) return;
            if ("launchMode" in e && (0, o.isStudioLaunchMode)(e.launchMode)) {
                t.src = B("/download/studio"), Z(null);
                return
            }
            t.referrerPolicy = "no-referrer";
            let n = l.window.location.href,
                a = await (0, r.getInstallerDeeplinkQueryParams)(n);
            return t.src = `${B("/download/client")}${a}`, (0, r.getWindowsInstallerFileName)(a)
        };
        return (0, t.jsxs)(t.Fragment, {
            children: [(0, t.jsx)("iframe", {
                ref: R,
                hidden: !0,
                title: "Roblox installer"
            }), null == f ? null : (0, t.jsx)(S, {
                download: () => F(f.params),
                launchGame: f.launch,
                unmount: () => {
                    Z(null)
                }
            }), x ? (0, t.jsx)(E, {
                unmount: () => {
                    X(!1)
                }
            }) : null, G ? (0, t.jsx)(I, {
                unmount: () => {
                    W(!1)
                }
            }) : null]
        })
    }], 879809)
}, 778764, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(744420);
    e.s(["default", 0, function(e) {
        let {
            script: r,
            nonce: l
        } = e, i = (0, n.useRef)(!1);
        return (0, a.useServerInsertedHTML)(() => {
            if (!i.current) return i.current = !0, (0, t.jsx)("script", {
                nonce: l,
                children: r
            }, "roblox-hybrid")
        }), null
    }])
}, 218963, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(357355);
    let a = {
            "Roblox.Friendship.FriendRequestSent": "friendRequestSent",
            "Roblox.Messages.MessageSent": "privateMessageSent",
            "Roblox.Settings.PushEnabledOnDevice": "enableAuthorizationForUser"
        },
        r = e => {
            let t, a = (t = n.window, t?.Roblox?.Hybrid?.Push),
                {
                    supports: r,
                    pushPermissionTrigger: l
                } = a ?? {};
            if (null != r && null != l) try {
                r.call(a, "pushPermissionTrigger", t => {
                    t && l.call(a, e)
                })
            } catch {}
        };
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            let e = n.document;
            if (null == e) return;
            let t = Object.entries(a).map(t => {
                let [n, a] = t, l = () => {
                    r(a)
                };
                return e.addEventListener(n, l), [n, l]
            });
            return () => {
                t.forEach(t => {
                    let [n, a] = t;
                    e.removeEventListener(n, a)
                })
            }
        }, []), null
    }, "pushPermissionActions", 0, a, "sendPushPermissionTrigger", 0, r])
}, 594841, e => {
    "use strict";
    var t = e.i(809804);
    let n = (0, e.i(865581).default)(() => e.A(373322), {
        loadableGenerated: {
            modules: [775300]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, t.jsx)(n, {})
    }])
}, 930, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(371847),
        a = e.i(285586);
    e.s(["default", 0, function(e) {
        let {
            pageName: r
        } = e;
        return (0, n.useEffect)(() => {
            null != r && (0, a.setTag)("internal-page-name", r)
        }, [r]), null == r ? null : (0, t.jsx)("meta", {
            name: "page-meta",
            "data-internal-page-name": r
        })
    }])
}, 214795, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(763170),
        a = e.i(889375),
        r = e.i(981498);
    let l = [2e3, 8e3, 2e4, 6e4];
    e.s(["default", 0, function(e) {
        let {
            pageName: i
        } = e;
        return (0, t.useEffect)(() => {
            let e = new AbortController,
                {
                    signal: t
                } = e;
            return (async () => {
                for (let [e, s] of l.entries()) {
                    if (await (0, n.abortableTimeout)(s, t), t.aborted) break;
                    {
                        let t = `heartbeat${e+1}`;
                        (0, a.sendEvent)("pageHeartbeat", t), (0, r.trackAppShellCounter)("PageHeartbeat", {
                            page: i ?? "unknown",
                            beat: t
                        })
                    }
                }
            })(), () => {
                e.abort()
            }
        }, [i]), null
    }])
}, 8888, e => {
    "use strict";
    let t, n;
    var a = e.i(371847),
        r = e.i(777734),
        l = e.i(357355),
        i = e.i(347330),
        s = e.i(683740),
        o = e.i(860430),
        c = e.i(84523),
        u = e.i(288014);
    let d = (0, o.fileDesc)("ChtldmVudC91c2VyX2V2ZW50X2Jhc2UucHJvdG8SBWV2ZW50It4HCg1Vc2VyRXZlbnRCYXNlEiUKB3VzZXJfaWQYASABKANCD5K+kgED4D4Bmr6SAQIIAUgAiAEBEiYKCHVzZXJfa2V5GAIgASgJQg+SvpIBA6g/AZq+kgECGAFIAYgBARIgCgljbGllbnRfaXAYAyABKAlCCJK+kgED6D4BSAKIAQESIQoKdXNlcl9hZ2VudBgEIAEoCUIIkr6SAQOgPwFIA4gBARInChBwbGF0Zm9ybV90eXBlX2lkGAUgASgDQgiSvpIBA+A/AUgEiAEBEikKEmJyb3dzZXJfdHJhY2tlcl9pZBgGIAEoA0IIkr6SAQPQPgFIBYgBARIoChFpc190cnVzdGVkX3NvdXJjZRgHIAEoCEIIkr6SAQOwPwFIBogBARIiCgt1c2VyX29yaWdpbhgIIAEoCUIIkr6SAQPYPwFIB4gBARIdCgZ0YXJnZXQYCSABKAlCCJK+kgEDiH0BSAiIAQESIQoKZXZlbnRfdHlwZRgKIAEoCUIIkr6SAQOQfQFICYgBARIfCghhcHBfbmFtZRgLIAEoCUIIkr6SAQO4PwFICogBARIxChtpbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHMYDCABKANCB4q+kgECCAFIC4gBARJEChFldmVudF9zdHJlYW1fdGFncxgNIAMoCzIpLmV2ZW50LlVzZXJFdmVudEJhc2UuRXZlbnRTdHJlYW1UYWdzRW50cnkSJgoPYXV0aF9zZXNzaW9uX2lkGA4gASgJQgiSvpIBA8A/AUgMiAEBEicKEGh0dHBfZmluZ2VycHJpbnQYDyABKAlCCJK+kgEDyD8BSA2IAQESJgoPdGxzX2ZpbmdlcnByaW50GBAgASgJQgiSvpIBA9A/AUgOiAEBGjYKFEV2ZW50U3RyZWFtVGFnc0VudHJ5EgsKA2tleRgBIAEoCRINCgV2YWx1ZRgCIAEoCToCOAFCCgoIX3VzZXJfaWRCCwoJX3VzZXJfa2V5QgwKCl9jbGllbnRfaXBCDQoLX3VzZXJfYWdlbnRCEwoRX3BsYXRmb3JtX3R5cGVfaWRCFQoTX2Jyb3dzZXJfdHJhY2tlcl9pZEIUChJfaXNfdHJ1c3RlZF9zb3VyY2VCDgoMX3VzZXJfb3JpZ2luQgkKB190YXJnZXRCDQoLX2V2ZW50X3R5cGVCCwoJX2FwcF9uYW1lQh4KHF9pbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHNCEgoQX2F1dGhfc2Vzc2lvbl9pZEITChFfaHR0cF9maW5nZXJwcmludEISChBfdGxzX2ZpbmdlcnByaW50QjBaLmdpdGh1Yi5yYnguY29tL3JvYmxveC9zY2hlbWEtcHJvdG9nZW4vZ28vZXZlbnRiBnByb3RvMw", [u.file_event_event_field_options]);
    var m = e.i(861856);
    let g = (0, o.fileDesc)("CiBldmVudHN0cmVhbS93ZWIvd2ViX3ZpdGFscy5wcm90bxIXZXZlbnRzdHJlYW0uZXZlbnRpbmdlc3QitQUKCVdlYlZpdGFscxInCg9sb2NhbF90aW1lc3RhbXAYASABKAlCCaK+kgEECgJsdEgAiAEBEi0KD3VzZXJfZXZlbnRfYmFzZRgCIAEoCzIULmV2ZW50LlVzZXJFdmVudEJhc2USHgoEcGFnZRgDIAEoCUILor6SAQYKBHBhZ2VIAYgBARIcCgN1cmwYBCABKAlCCqK+kgEFCgN1cmxIAogBARIfCgZsY3BfbXMYBSABKAFCCqK+kgEFCgNsY3BIA4gBARIfCgZmY3BfbXMYBiABKAFCCqK+kgEFCgNmY3BIBIgBARIhCgd0dGZiX21zGAcgASgBQguivpIBBgoEdHRmYkgFiAEBEhwKA2NscxgIIAEoAUIKor6SAQUKA2Nsc0gGiAEBEh8KBmlucF9tcxgJIAEoAUIKor6SAQUKA2lucEgHiAEBEjMKD3JlbmRlcl9wbGF0Zm9ybRgKIAEoCUIVor6SARAKDnJlbmRlclBsYXRmb3JtSAiIAQE6ygHK/JIBIwoMaW5nZXN0X3Byb3RvEgp3ZWJfdml0YWxzIgdkcyxob3Vy2vySAQYIiCcQgATi/JIBUCIDd3d3OjMKBFVzZXISDUNvbnN1bWVyIEFwcHMaGVBsYXRmb3JtcyAtIFdlYiAmIEJhY2tlbmQguRNCCyNjcC1iYWNrZW5kSgdQSDNQS01Y6vySATYKIGV2ZW50c3RyZWFtL3dlYi93ZWJfdml0YWxzLnByb3RvEhAKA3d3dxIJd2ViVml0YWxzGAf6/JIBAggBQhIKEF9sb2NhbF90aW1lc3RhbXBCBwoFX3BhZ2VCBgoEX3VybEIJCgdfbGNwX21zQgkKB19mY3BfbXNCCgoIX3R0ZmJfbXNCBgoEX2Nsc0IJCgdfaW5wX21zQhIKEF9yZW5kZXJfcGxhdGZvcm1COlo4Z2l0aHViLnJieC5jb20vcm9ibG94L3NjaGVtYS1wcm90b2dlbi9nby9ldmVudHN0cmVhbS93ZWJiBnByb3RvMw", [u.file_event_event_field_options, d, m.file_eventstream_core_hive_table_message_options]),
        p = (0, c.messageDesc)(g, 0);
    var b = e.i(868275),
        h = e.i(400661),
        A = e.i(343549),
        f = e.i(950814);
    e.i(508484), e.i(787386), e.i(778365);
    let y = (0, o.fileDesc)("ChVnb29nbGUvYXBpL2h0dHAucHJvdG8SCmdvb2dsZS5hcGkiVAoESHR0cBIjCgVydWxlcxgBIAMoCzIULmdvb2dsZS5hcGkuSHR0cFJ1bGUSJwofZnVsbHlfZGVjb2RlX3Jlc2VydmVkX2V4cGFuc2lvbhgCIAEoCCKBAgoISHR0cFJ1bGUSEAoIc2VsZWN0b3IYASABKAkSDQoDZ2V0GAIgASgJSAASDQoDcHV0GAMgASgJSAASDgoEcG9zdBgEIAEoCUgAEhAKBmRlbGV0ZRgFIAEoCUgAEg8KBXBhdGNoGAYgASgJSAASLwoGY3VzdG9tGAggASgLMh0uZ29vZ2xlLmFwaS5DdXN0b21IdHRwUGF0dGVybkgAEgwKBGJvZHkYByABKAkSFQoNcmVzcG9uc2VfYm9keRgMIAEoCRIxChNhZGRpdGlvbmFsX2JpbmRpbmdzGAsgAygLMhQuZ29vZ2xlLmFwaS5IdHRwUnVsZUIJCgdwYXR0ZXJuIi8KEUN1c3RvbUh0dHBQYXR0ZXJuEgwKBGtpbmQYASABKAkSDAoEcGF0aBgCIAEoCUJqCg5jb20uZ29vZ2xlLmFwaUIJSHR0cFByb3RvUAFaQWdvb2dsZS5nb2xhbmcub3JnL2dlbnByb3RvL2dvb2dsZWFwaXMvYXBpL2Fubm90YXRpb25zO2Fubm90YXRpb25z+AEBogIER0FQSWIGcHJvdG8z");
    var v = e.i(675618);
    let C = (0, o.fileDesc)("Chxnb29nbGUvYXBpL2Fubm90YXRpb25zLnByb3RvEgpnb29nbGUuYXBpOksKBGh0dHASHi5nb29nbGUucHJvdG9idWYuTWV0aG9kT3B0aW9ucxiwyrwiIAEoCzIULmdvb2dsZS5hcGkuSHR0cFJ1bGVSBGh0dHBCbgoOY29tLmdvb2dsZS5hcGlCEEFubm90YXRpb25zUHJvdG9QAVpBZ29vZ2xlLmdvbGFuZy5vcmcvZ2VucHJvdG8vZ29vZ2xlYXBpcy9hcGkvYW5ub3RhdGlvbnM7YW5ub3RhdGlvbnOiAgRHQVBJYgZwcm90bzM", [y, v.file_google_protobuf_descriptor]),
        Z = (0, o.fileDesc)("Cllyb2Jsb3gvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvdjEvZXhwZXJpZW5jZV9zaWduYWxzX2luZ2VzdC5wcm90bxI5cm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxIoIBCgVFdmVudBIOCgZzb3VyY2UYASABKAkSDwoHcGF5bG9hZBgCIAEoDBJYCgpyb2Jsb3hfY3R4GAMgASgLMkQucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlJvYmxveEN0eCKfAQoJUm9ibG94Q3R4EmIKB2hlYWRlcnMYASADKAsyUS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4LkhlYWRlcnNFbnRyeRouCgxIZWFkZXJzRW50cnkSCwoDa2V5GAEgASgJEg0KBXZhbHVlGAIgASgJOgI4ASJLCgZTb3VyY2USDAoEbmFtZRgBIAEoCRITCgtrYWZrYV90b3BpYxgCIAEoCRIPCgdibG9ja2VkGAMgASgIEg0KBW5vdGVzGAQgASgJIl0KB1NvdXJjZXMSUgoHc291cmNlcxgBIAMoCzJBLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5Tb3VyY2UiGwoIUmVzcG9uc2USDwoHbWVzc2FnZRgCIAEoCULPAQo9Y29tLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MUIcRXhwZXJpZW5jZVNpZ25hbHNJbmdlc3RQcm90b1ABWjJleHBlcmllbmNlc2lnbmFsc2luZ2VzdC9leHBlcmllbmNlc2lnbmFsc2luZ2VzdC92MaoCOVJvYmxveC5FeHBlcmllbmNlU2lnbmFsc0luZ2VzdC5FeHBlcmllbmNlU2lnbmFsc0luZ2VzdC5WMWIGcHJvdG8z"),
        w = (0, o.fileDesc)("Ch1yb2Jsb3gvcHJvdG9idWYvb3B0aW9ucy5wcm90bxIPcm9ibG94LnByb3RvYnVmIoQBChZTZXJ2aWNlQ29udHJhY3RPcHRpb25zEg8KB3B1Ymxpc2gYASABKAgSIwobY3NoYXJwX2dlbmVyYXRlX3NlcnZlcl9zdHViGAIgASgIEjQKLGludDY0X2lkX3dyYXBwZXJfZW50aXR5X2lkX2NzaGFycF9jb252ZXJzaW9uGAMgASgJOnQKEXNlcnZpY2VfY29udHJhY3RzEhwuZ29vZ2xlLnByb3RvYnVmLkZpbGVPcHRpb25zGNCGAyABKAsyJy5yb2Jsb3gucHJvdG9idWYuU2VydmljZUNvbnRyYWN0T3B0aW9uc1IQc2VydmljZUNvbnRyYWN0czo9CglzZW5zaXRpdmUSHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGNGGAyABKAhSCXNlbnNpdGl2ZTpACglzcWxfdmFsdWUSIS5nb29nbGUucHJvdG9idWYuRW51bVZhbHVlT3B0aW9ucxji1AMgASgJUghzcWxWYWx1ZUIRWg9yb2Jsb3gvcHJvdG9idWZiBnByb3RvMw", [v.file_google_protobuf_descriptor]),
        N = (0, o.fileDesc)("Cl1yb2Jsb3gvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvdjEvZXhwZXJpZW5jZV9zaWduYWxzX2luZ2VzdF9hcGkucHJvdG8SOXJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MSJkChBTZW5kQmF0Y2hSZXF1ZXN0ElAKBmV2ZW50cxgBIAMoCzJALnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5FdmVudCITChFTZW5kQmF0Y2hSZXNwb25zZSKZAgoZU2VuZE9wdGltaXplZEJhdGNoUmVxdWVzdBJyCgtzdWJfYmF0Y2hlcxgBIAMoCzJdLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5TZW5kT3B0aW1pemVkQmF0Y2hSZXF1ZXN0LlN1YkJhdGNoGocBCghTdWJCYXRjaBIOCgZzb3VyY2UYASABKAkSEAoIcGF5bG9hZHMYAiADKAwSWQoLcm9ibG94X2N0eHMYAyADKAsyRC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4IhwKGlNlbmRPcHRpbWl6ZWRCYXRjaFJlc3BvbnNlIpYBChdTZW5kVW5pZm9ybUJhdGNoUmVxdWVzdBIOCgZzb3VyY2UYASABKAkSEAoIcGF5bG9hZHMYAiADKAwSWQoLcm9ibG94X2N0eHMYAyADKAsyRC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4IhoKGFNlbmRVbmlmb3JtQmF0Y2hSZXNwb25zZSJjChBTZW5kRXZlbnRSZXF1ZXN0Ek8KBWV2ZW50GAEgASgLMkAucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkV2ZW50IhMKEVNlbmRFdmVudFJlc3BvbnNlIhQKEkxpc3RTb3VyY2VzUmVxdWVzdCJpChNMaXN0U291cmNlc1Jlc3BvbnNlElIKB3NvdXJjZXMYASADKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlIiAKEEdldFNvdXJjZVJlcXVlc3QSDAoEbmFtZRgBIAEoCSJmChFHZXRTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlImgKE0NyZWF0ZVNvdXJjZVJlcXVlc3QSUQoGc291cmNlGAEgASgLMkEucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNvdXJjZSJpChRDcmVhdGVTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlIo0BChNVcGRhdGVTb3VyY2VSZXF1ZXN0EgwKBG5hbWUYASABKAkSGAoLa2Fma2FfdG9waWMYAiABKAlIAIgBARIUCgdibG9ja2VkGAMgASgISAGIAQESEgoFbm90ZXMYBCABKAlIAogBAUIOCgxfa2Fma2FfdG9waWNCCgoIX2Jsb2NrZWRCCAoGX25vdGVzImkKFFVwZGF0ZVNvdXJjZVJlc3BvbnNlElEKBnNvdXJjZRgBIAEoCzJBLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5Tb3VyY2UiIwoTRGVsZXRlU291cmNlUmVxdWVzdBIMCgRuYW1lGAEgASgJIicKFERlbGV0ZVNvdXJjZVJlc3BvbnNlEg8KB2RlbGV0ZWQYASABKAgiIgoSVG91Y2hTb3VyY2VSZXF1ZXN0EgwKBG5hbWUYASABKAkiaAoTVG91Y2hTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlMqgQChpFeHBlcmllbmNlU2lnbmFsc0luZ2VzdEFQSRK9AQoJU2VuZEJhdGNoEksucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRCYXRjaFJlcXVlc3QaTC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZEJhdGNoUmVzcG9uc2UiFYLT5JMCDyIKL3YxL2V2ZW50czoBKhLiAQoSU2VuZE9wdGltaXplZEJhdGNoElQucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRPcHRpbWl6ZWRCYXRjaFJlcXVlc3QaVS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZE9wdGltaXplZEJhdGNoUmVzcG9uc2UiH4LT5JMCGSIUL3YxL2V2ZW50cy9vcHRpbWl6ZWQ6ASoS2gEKEFNlbmRVbmlmb3JtQmF0Y2gSUi5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZFVuaWZvcm1CYXRjaFJlcXVlc3QaUy5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZFVuaWZvcm1CYXRjaFJlc3BvbnNlIh2C0+STAhciEi92MS9ldmVudHMvdW5pZm9ybToBKhLEAQoJU2VuZEV2ZW50Eksucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRFdmVudFJlcXVlc3QaTC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZEV2ZW50UmVzcG9uc2UiHILT5JMCFiIRL3YxL2V2ZW50cy9zaW5nbGU6ASoSwQEKC0xpc3RTb3VyY2VzEk0ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkxpc3RTb3VyY2VzUmVxdWVzdBpOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5MaXN0U291cmNlc1Jlc3BvbnNlIhOC0+STAg0SCy92MS9zb3VyY2VzEsIBCglHZXRTb3VyY2USSy5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuR2V0U291cmNlUmVxdWVzdBpMLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5HZXRTb3VyY2VSZXNwb25zZSIagtPkkwIUEhIvdjEvc291cmNlcy97bmFtZX0SxwEKDENyZWF0ZVNvdXJjZRJOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5DcmVhdGVTb3VyY2VSZXF1ZXN0Gk8ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkNyZWF0ZVNvdXJjZVJlc3BvbnNlIhaC0+STAhAiCy92MS9zb3VyY2VzOgEqEs4BCgxVcGRhdGVTb3VyY2USTi5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuVXBkYXRlU291cmNlUmVxdWVzdBpPLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5VcGRhdGVTb3VyY2VSZXNwb25zZSIdgtPkkwIXMhIvdjEvc291cmNlcy97bmFtZX06ASoSywEKDERlbGV0ZVNvdXJjZRJOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5EZWxldGVTb3VyY2VSZXF1ZXN0Gk8ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkRlbGV0ZVNvdXJjZVJlc3BvbnNlIhqC0+STAhQqEi92MS9zb3VyY2VzL3tuYW1lfRLOAQoLVG91Y2hTb3VyY2USTS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuVG91Y2hTb3VyY2VSZXF1ZXN0Gk4ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlRvdWNoU291cmNlUmVzcG9uc2UiIILT5JMCGiIYL3YxL3NvdXJjZXMve25hbWV9L3RvdWNoQtgBCj1jb20ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxQh9FeHBlcmllbmNlU2lnbmFsc0luZ2VzdEFwaVByb3RvUAFaMmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0L2V4cGVyaWVuY2VzaWduYWxzaW5nZXN0L3YxqgI5Um9ibG94LkV4cGVyaWVuY2VTaWduYWxzSW5nZXN0LkV4cGVyaWVuY2VTaWduYWxzSW5nZXN0LlYxgrUYAggBYgZwcm90bzM", [C, Z, w]),
        V = (0, c.messageDesc)(N, 2),
        x = (0, c.messageDesc)(N, 2, 0),
        S = (0, c.messageDesc)(N, 6);
    var E = class {
            async sendEvent(e, t) {
                try {
                    let n = (0, h.toBinary)(e, (0, A.create)(e, t), {
                            writeUnknownFields: !1
                        }),
                        a = (0, A.create)(S, {
                            event: {
                                source: e.typeName,
                                payload: n
                            }
                        }),
                        r = await fetch(`${this.baseUrl}/v1/events/single`, {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf",
                                "Content-Encoding": "gzip"
                            },
                            body: (0, f.gzipSync)((0, h.toBinary)(S, a, {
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
                    for (let n of e) {
                        let e = n.schema.typeName;
                        t.has(e) || t.set(e, []), t.get(e).push(n)
                    }
                    let n = Array.from(t.entries()).map(e => {
                            let [t, n] = e, a = n.map(e => {
                                let {
                                    schema: t,
                                    msg: n
                                } = e;
                                return (0, h.toBinary)(t, (0, A.create)(t, n), {
                                    writeUnknownFields: !1
                                })
                            });
                            return (0, A.create)(x, {
                                source: t,
                                payloads: a
                            })
                        }),
                        a = (0, A.create)(V, {
                            subBatches: n
                        }),
                        r = await fetch(`${this.baseUrl}/v1/events/optimized`, {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf",
                                "Content-Encoding": "gzip"
                            },
                            body: (0, f.gzipSync)((0, h.toBinary)(V, a, {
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
                (0, b._)(this, "baseUrl", void 0), this.baseUrl = e.replace(/\/$/, "") + "/experience-signals-ingest/public"
            }
        },
        I = e.i(559659),
        B = e.i(358239);
    let X = (0, I.createFireTelemetryHistogram)("WWW_PageTelemetry", {}),
        G = {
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
            GiftCardsLanding: .5,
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
        W = /[^A-Za-z0-9_]/g,
        T = {
            ttfb: "TTFB",
            fcp: "FCP",
            lcp: "LCP",
            inp: "INP",
            cls: "CLS",
            interactive: "Interactive",
            paintToInteractive: "PaintToInteractive"
        };
    var R = e.i(245837),
        F = e.i(725397),
        L = e.i(178841),
        j = e.i(931070);
    let Y = () => ({
            started: !1,
            pageName: void 0,
            pageLabels: {},
            measurements: {},
            hydratedAt: void 0,
            sent: !1
        }),
        k = Y(),
        P = e => t => {
            k.measurements[e] = {
                value: t.value
            }
        };
    e.s(["default", 0, function(e) {
        let {
            pageName: o
        } = e, c = (0, j.usePath)();
        return (0, a.useEffect)(() => {
            k.started || (k.started = !0, k.pageName = o, k.pageLabels = {
                route: (0, L.getPageRoute)(c),
                domain: (0, F.getPageDomain)()
            }, k.hydratedAt = l.document?.visibilityState !== "hidden" || "prerendering" in l.document && !0 === l.document.prerendering ? performance.now() : void 0, (0, r.onLCP)(P("lcp")), (0, r.onFCP)(P("fcp")), (0, r.onTTFB)(P("ttfb")), (0, r.onCLS)(P("cls")), (0, r.onINP)(P("inp")))
        }, []), (0, a.useEffect)(() => {
            let e = () => {
                "hidden" === document.visibilityState && (() => {
                    if (k.sent) return;
                    k.sent = !0;
                    let {
                        measurements: e,
                        hydratedAt: a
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
                    let l = e.fcp?.value;
                    if (void 0 !== a && void 0 !== l) {
                        let t = (e => {
                            let [t] = performance.getEntriesByType("navigation");
                            return Math.max(e - (null != t && "activationStart" in t && "number" == typeof t.activationStart ? t.activationStart : 0), 0)
                        })(a);
                        e.interactive = {
                            value: t
                        }, l <= t && (e.paintToInteractive = {
                            value: t - l
                        })
                    }! function(e, a, r, l, i, o, c) {
                        if (!a) return;
                        let u = a.lcp?.value,
                            d = a.fcp?.value,
                            m = a.ttfb?.value,
                            g = a.cls?.value,
                            b = a.inp?.value;
                        if ([u, d, m, g, b].some(e => "number" == typeof e)) try {
                            ((null == t || n !== e) && (t = new E({
                                baseUrl: e
                            }), n = e), t).sendEvent(p, {
                                    localTimestamp: new Date().toISOString(),
                                    userEventBase: {
                                        userId: function(e) {
                                            if (null != e) return "bigint" == typeof e ? e : ("number" == typeof e ? (0, s.bigIntFromNumber)(e) : (0, s.parseBigInt)(e)) ?? void 0
                                        }(r)
                                    },
                                    page: l,
                                    url: window.location.href,
                                    lcpMs: u,
                                    fcpMs: d,
                                    ttfbMs: m,
                                    cls: g,
                                    inpMs: b,
                                    renderPlatform: o
                                }).catch(() => {}),
                                function(e, t, n) {
                                    let a = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {};
                                    if (!e) return;
                                    let r = (void 0 === t || "" === t ? "Unknown" : t).replace(W, "_");
                                    if (Math.random() >= (G[r] ?? .05)) return;
                                    let {
                                        appType: l,
                                        browser: i,
                                        deviceType: s,
                                        operatingSystem: o
                                    } = (0, B.getDeviceClient)(), c = {
                                        appType: l,
                                        browser: i,
                                        host: n,
                                        deviceType: s,
                                        os: o,
                                        ...null != a.route && {
                                            route: a.route
                                        },
                                        ...null != a.domain && {
                                            domain: a.domain
                                        }
                                    }, u = !1;
                                    for (let [t, n] of Object.entries(T)) {
                                        let a = e[t]?.value;
                                        "number" == typeof a && (X(`PagePerf_${n}_${r}`, c, a), u = !0)
                                    }
                                    u && (0, I.flushTelemetryHistograms)()
                                }(a, i, o, c)
                        } catch (e) {
                            console.error("[PERF] Failed to send web vitals:", e)
                        }
                    }(R.default.apiGatewayUrl, e, (0, i.getCurrentUser)()?.id, o, k.pageName, "nextjs", k.pageLabels)
                })()
            };
            return document.addEventListener("visibilitychange", e), () => {
                document.removeEventListener("visibilitychange", e)
            }
        }, [o]), null
    }, "resetDocumentLoadForTests", 0, () => {
        k = Y()
    }], 8888)
}, 967069, e => {
    "use strict";
    var t = e.i(809804),
        n = e.i(526005),
        a = e.i(708923),
        r = e.i(307966),
        l = e.i(655455),
        i = e.i(587541),
        s = e.i(690255),
        o = e.i(801827),
        c = e.i(360702),
        u = e.i(883355),
        d = e.i(646424),
        m = e.i(519003);
    e.i(350223);
    var g = e.i(874296);
    let p = g.object({
            cooldownPeriodInMs: g.number()
        }),
        b = g.object({
            id: g.string(),
            agreementType: g.string(),
            clientType: g.literal(["Web"]),
            regulationType: g.string(),
            displayUrl: g.string(),
            agreementBodyText: g.nullish(g.string()),
            action: g.optional(g.string())
        }),
        h = g.array(b),
        A = c.AsyncResult.fn(async e => {
            let t = u.getItem("userAgreements");
            if (t?.version === 0) {
                let n = t.data[e];
                if (null != n) {
                    let {
                        cooldownPeriodInMs: e
                    } = await d.get((0, m.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-agreements-policy"), p, {
                        credentials: "include"
                    }).getOrDefault({
                        cooldownPeriodInMs: 864e5
                    });
                    if (Date.now() < n + e) return (0, c.ok)([])
                }
            }
            return d.get((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/agreements-resolution/web"), h, {
                credentials: "include"
            }).inspect(n => {
                if (0 === n.length && (null == t || 0 === t.version)) {
                    let n = t?.data ?? {};
                    n[e] = Date.now();
                    let a = Object.entries(n);
                    a.length > 100 && (a = a.sort((e, t) => e[1] - t[1]).slice(-100)), u.setItem("userAgreements", {
                        version: 0,
                        data: Object.fromEntries(a)
                    })
                }
            })
        }),
        f = {
            TermsOfService: "Modal.Agreement.TermsOfService",
            PrivacyPolicy: "Modal.Agreement.PrivacyPolicy",
            RiderTerms: "Modal.Agreement.RiderTerms",
            ChildrenPrivacyPolicy: "Modal.Agreement.ChildrenPrivacyPolicy"
        };
    e.s(["default", 0, function(e) {
        let {
            userId: c
        } = e, u = (0, o.useTranslations)("CommonUI.UserAgreements"), {
            data: g
        } = (0, a.useQuery)({
            queryKey: ["outstanding-user-agreements", c],
            queryFn: () => A(c).getOrThrow(),
            staleTime: 1 / 0
        }), p = (0, n.useMutation)({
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
                }, d.postUntyped((0, m.getPageBaseUrls)().apiGateway.withPath("/user-agreements/v1/acceptances"), t, {
                    credentials: "include"
                })).getOrThrow()
            }
        }), b = g?.find(e => null != e.agreementBodyText)?.agreementBodyText;
        return null == g || 0 === g.length || p.isSuccess ? null : (0, t.jsx)(l.Dialog, {
            open: !0,
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            children: (0, t.jsxs)(l.DialogContent, {
                children: [(0, t.jsxs)(l.DialogBody, {
                    className: "flex flex-col items-start gap-medium",
                    children: [(0, t.jsx)(l.DialogTitle, {
                        className: "text-heading-large content-emphasis",
                        children: u("Modal.Title")
                    }), (0, t.jsx)("p", {
                        className: "text-body-large content-default",
                        children: b ?? u("Modal.Body")
                    }), (0, t.jsx)("ul", {
                        className: "flex flex-col gap-medium",
                        children: g.map(e => {
                            let {
                                id: n,
                                agreementType: a,
                                displayUrl: r
                            } = e;
                            return i.Url.parse(r).map(e => (0, t.jsx)("li", {
                                children: (0, t.jsx)(s.Link, {
                                    href: e,
                                    target: "_blank",
                                    rel: "noreferrer",
                                    className: "text-body-large content-link",
                                    children: Object.hasOwn(f, a) ? u(f[a]) : r
                                })
                            }, n)).getOrNull()
                        })
                    })]
                }), (0, t.jsx)(l.DialogFooter, {
                    className: "flex",
                    children: (0, t.jsx)(r.Button, {
                        variant: "Emphasis",
                        size: "Medium",
                        className: "fill basis-0",
                        isDisabled: p.isPending,
                        onClick: () => {
                            p.isPending || p.mutate(g)
                        },
                        children: u("Modal.Agree")
                    })
                })]
            })
        })
    }], 967069)
}, 931637, e => {
    "use strict";
    let t;
    var n = e.i(809804),
        a = e.i(910030),
        r = e.i(391855),
        l = e.i(784859);
    let i = () => new a.QueryClient({
        defaultOptions: {
            queries: {
                retry: !1
            }
        }
    });
    e.s(["default", 0, function(e) {
        let {
            children: a
        } = e;
        return (0, n.jsx)(r.QueryClientProvider, {
            client: l.isServer ? i() : t ??= i(),
            children: a
        })
    }])
}, 180158, e => {
    "use strict";
    var t = e.i(809804);
    let n = (0, e.i(371847).createContext)(null);
    e.s(["default", 0, function(e) {
        let {
            appMode: a,
            children: r
        } = e;
        return (0, t.jsx)(n.Provider, {
            value: a,
            children: r
        })
    }], 180158)
}]);

//# debugId=2b5eb24f-2132-82d2-df66-b67cb2bfac33
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0pvte0ueynznf.js.map