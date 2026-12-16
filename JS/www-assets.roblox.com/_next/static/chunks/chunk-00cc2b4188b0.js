;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "273ad57e-b778-e213-7be8-79ba8682be99")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 935027, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        s = e.i(865581),
        n = e.i(357355),
        l = e.i(713639),
        r = e.i(801827),
        u = e.i(116163);
    let i = (0, s.default)(() => (e.A(231660).then(e => {
            let {
                prefetchPrivateMessagesStartupRequests: t
            } = e;
            t()
        }).catch(() => {}), e.A(482195)), {
            loadableGenerated: {
                modules: [325952]
            },
            ssr: !1,
            loading: () => null
        }),
        c = ["Feature:Messages", "Feature:ProfileBadges"],
        m = e => {
            let {
                inboxHeading: t,
                controlHeading: s
            } = e, l = (0, a.use)(t);
            return (0, a.useEffect)(() => {
                null != l && null != n.document && (n.document.title = `${l} - Roblox`)
            }, [l]), l ?? s
        };
    e.s(["default", 0, function(e) {
        let {
            inboxHeading: s
        } = e, n = (0, r.useTranslationsInternal)(), d = (0, l.useFormatter)(), o = (0, a.useMemo)(() => (e, t, a) => {
            let s = e.replaceAll(".", ":"),
                l = c.find(e => n.has(`${e}.${s}`));
            return l ? n(`${l}.${s}`) : a ?? ""
        }, [n]), h = (0, a.useCallback)(e => {
            let {
                userId: a,
                altName: s
            } = e;
            return (0, t.jsx)(u.Thumbnail2d, {
                targetId: a,
                type: "AvatarHeadShot",
                altName: s
            })
        }, []), g = (0, a.useMemo)(() => e => {
            let t = new Date(e);
            if (Number.isNaN(t.getTime())) return "";
            let a = t.getFullYear() === new Date().getFullYear() ? d.dateTime(t, {
                month: "short",
                day: "numeric"
            }) : d.dateTime(t, {
                year: "numeric",
                month: "numeric",
                day: "numeric"
            });
            return `${a} | ${d.dateTime(t,{hour:"numeric",minute:"numeric"})}`
        }, [d]), f = (0, a.useMemo)(() => e => {
            let t = new Date(e);
            return Number.isNaN(t.getTime()) ? "" : d.dateTime(t, {
                dateStyle: "full"
            })
        }, [d]);
        return (0, t.jsx)(i, {
            translate: o,
            renderThumbnail: h,
            formatListDate: g,
            formatDetailDate: f,
            heading: (0, t.jsx)(a.Suspense, {
                fallback: o("Heading.Message"),
                children: (0, t.jsx)(m, {
                    inboxHeading: s,
                    controlHeading: o("Heading.Message")
                })
            })
        })
    }])
}, 231660, e => {
    e.v(t => Promise.all(["static/chunks/0yslyddjb4pf~.js", "static/chunks/0w_67x6lu0try.js"].map(t => e.l(t))).then(() => t(56965)))
}, 482195, e => {
    e.v(t => Promise.all(["static/chunks/05-93.26nbtt7.js", "static/chunks/0w_67x6lu0try.js", "static/chunks/0r60a2~_n_.nf.js", "static/chunks/0.dfs.yhrg8ps.js", "static/chunks/0ak4u_.7q-nex.css"].map(t => e.l(t))).then(() => t(325952)))
}]);

//# debugId=273ad57e-b778-e213-7be8-79ba8682be99
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0gm68425je57s.js.map