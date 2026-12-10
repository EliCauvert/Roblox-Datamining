;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d961446c-49dd-94c3-9c48-e41c13371bae")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 935027, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        s = e.i(865581),
        r = e.i(713639),
        l = e.i(801827),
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
        n = ["Feature:Messages", "Feature:ProfileBadges"];
    e.s(["default", 0, function() {
        let e = (0, l.useTranslationsInternal)(),
            s = (0, r.useFormatter)(),
            c = (0, a.useMemo)(() => (t, a, s) => {
                let r = t.replaceAll(".", ":"),
                    l = n.find(t => e.has(`${t}.${r}`));
                return l ? e(`${l}.${r}`) : s ?? ""
            }, [e]),
            m = (0, a.useCallback)(e => {
                let {
                    userId: a,
                    altName: s
                } = e;
                return (0, t.jsx)(u.Thumbnail2d, {
                    targetId: a,
                    type: "AvatarHeadShot",
                    altName: s
                })
            }, []),
            o = (0, a.useMemo)(() => e => {
                let t = new Date(e);
                if (Number.isNaN(t.getTime())) return "";
                let a = t.getFullYear() === new Date().getFullYear() ? s.dateTime(t, {
                    month: "short",
                    day: "numeric"
                }) : s.dateTime(t, {
                    year: "numeric",
                    month: "numeric",
                    day: "numeric"
                });
                return `${a} | ${s.dateTime(t,{hour:"numeric",minute:"numeric"})}`
            }, [s]),
            h = (0, a.useMemo)(() => e => {
                let t = new Date(e);
                return Number.isNaN(t.getTime()) ? "" : s.dateTime(t, {
                    dateStyle: "full"
                })
            }, [s]);
        return (0, t.jsx)(i, {
            translate: c,
            renderThumbnail: m,
            formatListDate: o,
            formatDetailDate: h
        })
    }])
}, 231660, e => {
    e.v(t => Promise.all(["static/chunks/0-u59w~-0y-3c.js", "static/chunks/0w_67x6lu0try.js"].map(t => e.l(t))).then(() => t(56965)))
}, 482195, e => {
    e.v(t => Promise.all(["static/chunks/0~a53708h1sws.js", "static/chunks/0w_67x6lu0try.js", "static/chunks/0qiwajk_41ru_.js", "static/chunks/0pvlv6q79gp6t.js", "static/chunks/0est.x8l-3qkv.css"].map(t => e.l(t))).then(() => t(325952)))
}]);

//# debugId=d961446c-49dd-94c3-9c48-e41c13371bae
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0jzeu8pjd-bws.js.map