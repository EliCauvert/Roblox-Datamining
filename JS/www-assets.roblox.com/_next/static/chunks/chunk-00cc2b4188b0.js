;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "96bdcfc2-bec2-8ac8-b24d-43dea09c06b3")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 935027, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        s = e.i(865581),
        l = e.i(357355),
        n = e.i(713639),
        u = e.i(801827),
        r = e.i(116163);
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
            } = e, n = (0, a.use)(t);
            return (0, a.useEffect)(() => {
                null != n && null != l.document && (l.document.title = `${n} - Roblox`)
            }, [n]), n ?? s
        };
    e.s(["default", 0, function(e) {
        let {
            inboxHeading: s
        } = e, l = (0, u.useTranslationsInternal)(), o = (0, n.useFormatter)(), d = (0, a.useMemo)(() => (e, t, a) => {
            let s = e.replaceAll(".", ":"),
                n = c.find(e => l.has(`${e}.${s}`));
            return n ? l(`${n}.${s}`) : a ?? ""
        }, [l]), h = (0, a.useCallback)(e => {
            let {
                userId: a,
                altName: s
            } = e;
            return (0, t.jsx)(r.Thumbnail2d, {
                targetId: a,
                type: "AvatarHeadShot",
                altName: s
            })
        }, []), g = (0, a.useMemo)(() => e => {
            let t = new Date(e);
            if (Number.isNaN(t.getTime())) return "";
            let a = t.getFullYear() === new Date().getFullYear() ? o.dateTime(t, {
                month: "short",
                day: "numeric"
            }) : o.dateTime(t, {
                year: "numeric",
                month: "numeric",
                day: "numeric"
            });
            return `${a} | ${o.dateTime(t,{hour:"numeric",minute:"numeric"})}`
        }, [o]), f = (0, a.useMemo)(() => e => {
            let t = new Date(e);
            return Number.isNaN(t.getTime()) ? "" : o.dateTime(t, {
                dateStyle: "full"
            })
        }, [o]);
        return (0, t.jsx)(i, {
            translate: d,
            renderThumbnail: h,
            formatListDate: g,
            formatDetailDate: f,
            heading: (0, t.jsx)(a.Suspense, {
                fallback: d("Heading.Message"),
                children: (0, t.jsx)(m, {
                    inboxHeading: s,
                    controlHeading: d("Heading.Message")
                })
            })
        })
    }])
}, 231660, e => {
    e.v(t => Promise.all(["static/chunks/0yslyddjb4pf~.js", "static/chunks/0w_67x6lu0try.js"].map(t => e.l(t))).then(() => t(56965)))
}, 482195, e => {
    e.v(t => Promise.all(["static/chunks/05-93.26nbtt7.js", "static/chunks/0w_67x6lu0try.js", "static/chunks/0hv9dm30j35f5.js", "static/chunks/0qlm4k_.k5ej9.js", "static/chunks/0cup3otw7fe0~.css"].map(t => e.l(t))).then(() => t(325952)))
}]);

//# debugId=96bdcfc2-bec2-8ac8-b24d-43dea09c06b3
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0b7.lw8i8t~.m.js.map