;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "1d01f63c-c089-6a63-24e3-6d097e4e7022")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 361185, e => {
    "use strict";
    var s = e.i(371847),
        a = e.i(745911),
        t = e.i(682877),
        i = e.i(61907);
    e.s(["useFullKeyTranslations", 0, () => {
        let e = (0, a.useTranslations)();
        return (0, s.useMemo)(() => ({
            translateFullKey: (0, t.adaptFullKeyTranslator)(e)
        }), [e])
    }, "useTranslations", 0, e => {
        let l = (0, a.useTranslations)((0, i.fromPeriodToColonDelimited)(e));
        return (0, s.useMemo)(() => (0, t.adaptTranslator)(l, e), [l, e])
    }])
}, 564035, e => {
    "use strict";
    e.s(["assetUrl", 0, e => "string" == typeof e ? e : e.src])
}, 202503, e => {
    "use strict";
    let s = ["Asset", "BundleThumbnail", "Avatar", "Outfit", "AvatarHeadShot", "GameIcon", "GameThumbnail", "GamePass", "Look", "GroupIcon"];
    e.s(["ThumbnailAvatarsSize", 0, {
        size100: "100x100",
        size352: "352x352",
        size720: "720x720"
    }, "ThumbnailGameIconSize", 0, {
        size50: "50x50",
        size150: "150x150",
        size256: "256x256",
        size512: "512x512"
    }, "isThumbnailType", 0, e => s.includes(e)])
}, 660335, e => {
    "use strict";
    var s = e.i(809804),
        a = e.i(361185);

    function t(e) {
        let {
            className: a
        } = e;
        return (0, s.jsx)("div", {
            className: `bg-shift-100 ${a}`
        })
    }

    function i() {
        let e = (0, a.useTranslations)("Feature.Avatar");
        return (0, s.jsxs)("div", {
            role: "status",
            "aria-label": e("Message.Loading"),
            className: "flex flex-col gap-large",
            children: [(0, s.jsx)("div", {
                className: "flex gap-small",
                children: Array.from({
                    length: 6
                }, (e, a) => (0, s.jsx)(t, {
                    className: "height-1000 width-[96px] radius-medium"
                }, a))
            }), (0, s.jsx)("div", {
                className: "flex flex-wrap gap-medium",
                children: Array.from({
                    length: 14
                }, (e, a) => (0, s.jsxs)("div", {
                    className: "flex flex-col gap-small width-[126px]",
                    children: [(0, s.jsx)(t, {
                        className: "height-[126px] radius-medium"
                    }), (0, s.jsx)(t, {
                        className: "height-[14px] width-[80%] radius-small"
                    })]
                }, a))
            })]
        })
    }
    e.s(["AvatarItemsSkeleton", 0, i, "default", 0, function() {
        return (0, s.jsxs)("div", {
            "aria-busy": "true",
            className: "flex flex-col gap-large width-full max-width-[1238px] margin-x-auto padding-y-large",
            children: [(0, s.jsxs)("div", {
                className: "flex items-center justify-between",
                children: [(0, s.jsx)(t, {
                    className: "height-[32px] width-[160px] radius-small"
                }), (0, s.jsx)(t, {
                    className: "height-1000 width-[120px] radius-medium"
                })]
            }), (0, s.jsxs)("div", {
                className: "flex gap-large",
                children: [(0, s.jsx)(t, {
                    className: "shrink-0 height-[352px] width-[277px] radius-medium"
                }), (0, s.jsx)("div", {
                    className: "grow",
                    children: (0, s.jsx)(i, {})
                })]
            })]
        })
    }])
}, 916613, e => {
    "use strict";
    var s = e.i(809804),
        a = e.i(865581),
        t = e.i(660335);
    let i = (0, a.default)(() => (e.A(510833).then(e => {
        let {
            prefetchAvatarStartupRequests: s
        } = e;
        s()
    }).catch(() => {}), e.A(297950)), {
        loadableGenerated: {
            modules: [490091]
        },
        ssr: !1,
        loading: () => (0, s.jsx)("div", {
            className: "height-[calc(100vh-40px)] width-full",
            children: (0, s.jsx)(t.default, {})
        })
    });
    e.s(["default", 0, function() {
        return (0, s.jsx)(i, {})
    }])
}, 429268, e => {
    e.q("https://www-assets.roblox.com/_next/static/media/avatar-upsell-background.svg.14ql4.l4t62eb.svg")
}, 302575, e => {
    "use strict";
    var s = e.i(809804),
        a = e.i(309937),
        t = e.i(361185),
        i = e.i(982249),
        l = e.i(116163),
        n = e.i(564035);
    let r = {
            src: e.i(429268).default,
            width: 300,
            height: 300,
            blurWidth: 0,
            blurHeight: 0
        },
        c = e.i(202503).ThumbnailAvatarsSize.size352;
    var u = e.i(371847),
        h = e.i(245837),
        d = e.i(341332);
    let o = function() {
            let {
                operatingSystem: e
            } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, s = (0, d.getDeviceMeta)(), a = "u" < typeof navigator ? "" : navigator.userAgent, t = null != e ? "ios" === e : s?.isIosDevice ?? /iPad|iPhone|iPod/.test(a), i = null != e ? "android" === e : s?.isAndroidDevice ?? a.toLowerCase().includes("android"), l = t ? h.default.iosAppStoreLink : i ? h.default.googlePlayStoreLink : h.default.appProtocolUrl, n = h.default.appProtocolUrl, r = (0, u.useCallback)(() => {
                setTimeout(() => {
                    document.hasFocus() && (window.location.href = l)
                }, 500)
            }, [l]);
            return (0, u.useMemo)(() => ({
                protocolUrl: n,
                storeFallbackUrl: l,
                launchApp: r
            }), [r, n, l])
        },
        m = function() {
            let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                u = (0, t.useTranslations)("Feature.Avatar"),
                {
                    protocolUrl: h,
                    launchApp: d
                } = o(e),
                m = (0, a.userId)(),
                x = (0, a.name)() ?? "";
            return (0, s.jsxs)("div", {
                className: "height-[calc(100vh-40px)] width-full flex flex-col landscape:flex-row",
                style: {
                    backgroundImage: `url(${(0,n.assetUrl)(r)})`,
                    backgroundSize: "cover"
                },
                children: [(0, s.jsx)("div", {
                    className: "height-[50%] width-full min-height-0 flex items-center justify-center landscape:height-full landscape:width-[50%]",
                    children: null != m && (0, s.jsx)("div", {
                        id: "UserAvatar",
                        className: "height-[72%] max-height-[352px] flex items-center justify-center",
                        children: (0, s.jsx)(l.Thumbnail2d, {
                            type: "Avatar",
                            targetId: m,
                            size: c,
                            format: "png",
                            altName: x,
                            containerClassName: "height-full bg-transparent",
                            imgClassName: "height-full width-auto margin-x-auto"
                        })
                    })
                }), (0, s.jsx)("div", {
                    className: "height-[50%] width-full min-height-0 flex items-stretch justify-center landscape:height-full landscape:width-[50%] landscape:padding-xxlarge",
                    children: (0, s.jsxs)("section", {
                        className: "height-full width-full bg-surface-200 flex flex-col items-center padding-top-[82px] text-align-x-center",
                        children: [(0, s.jsx)("h1", {
                            className: "margin-none text-heading-large content-emphasis",
                            children: u("Heading.AvatarPageTitle")
                        }), (0, s.jsx)("p", {
                            className: "margin-none max-width-[300px] text-body-medium content-muted",
                            children: u("Description.AvatarEditorUpsell")
                        }), (0, s.jsx)(i.Button, {
                            as: "a",
                            href: h,
                            size: "Large",
                            variant: "Standard",
                            className: "margin-top-small min-width-[180px] stroke-standard stroke-emphasis bg-transparent",
                            onClick: d,
                            children: u("Action.OpenRobloxApp")
                        })]
                    })
                })]
            })
        };
    e.s(["default", 0, function(e) {
        let {
            operatingSystem: a
        } = e;
        return (0, s.jsx)(m, {
            operatingSystem: a
        })
    }], 302575)
}, 510833, e => {
    e.v(s => Promise.all(["static/chunks/0otet6zo9suth.js"].map(s => e.l(s))).then(() => s(965437)))
}, 297950, e => {
    e.v(s => Promise.all(["static/chunks/0pjyl6c3gcagb.js", "static/chunks/0.i_soj33je94.js", "static/chunks/0m80-polvhelp.js", "static/chunks/10jz538af0qhx.js", "static/chunks/0ggfmlv9xh9k4.js", "static/chunks/0iau7c-a79ezz.js", "static/chunks/0uwd38yz4zvvi.js", "static/chunks/0z2kjac4s1srk.js", "static/chunks/17jz6xeavy18r.js", "static/chunks/0byta7eeht1ea.js", "static/chunks/13vs1zmiave2t.css", "static/chunks/10xecnm1g-ejt.css", "static/chunks/0b-qtlxl6b07b.css", "static/chunks/0k2-d-z3me-ni.css", "static/chunks/14u-2hfv25pwz.css"].map(s => e.l(s))).then(() => s(490091)))
}]);

//# debugId=1d01f63c-c089-6a63-24e3-6d097e4e7022
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0i.cqucq9c3md.js.map