;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "088a807a-f4dd-ce38-b8f1-f90fa39aa349")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 935027, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        r = e.i(865581),
        s = e.i(713639),
        u = e.i(801827),
        l = e.i(116163);
    let n = (0, r.default)(() => (e.A(231660).then(e => {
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
        i = ["Feature:Messages", "Feature:ProfileBadges"];
    e.s(["default", 0, function() {
        let e = (0, u.useTranslationsInternal)(),
            r = (0, s.useFormatter)(),
            c = (0, a.useMemo)(() => (t, a, r) => {
                let s = t.replaceAll(".", ":"),
                    u = i.find(t => e.has(`${t}.${s}`));
                return u ? e(`${u}.${s}`) : r ?? ""
            }, [e]),
            m = (0, a.useCallback)(e => {
                let {
                    userId: a,
                    altName: r
                } = e;
                return (0, t.jsx)(l.Thumbnail2d, {
                    targetId: a,
                    type: "AvatarHeadShot",
                    altName: r
                })
            }, []),
            o = (0, a.useMemo)(() => e => {
                let t = new Date(e);
                if (Number.isNaN(t.getTime())) return "";
                let a = t.getFullYear() === new Date().getFullYear() ? r.dateTime(t, {
                    month: "short",
                    day: "numeric"
                }) : r.dateTime(t, {
                    year: "numeric",
                    month: "numeric",
                    day: "numeric"
                });
                return `${a} | ${r.dateTime(t,{hour:"numeric",minute:"numeric"})}`
            }, [r]),
            d = (0, a.useMemo)(() => e => {
                let t = new Date(e);
                return Number.isNaN(t.getTime()) ? "" : r.dateTime(t, {
                    dateStyle: "full"
                })
            }, [r]);
        return (0, t.jsx)(n, {
            translate: c,
            renderThumbnail: m,
            formatListDate: o,
            formatDetailDate: d
        })
    }])
}, 231660, e => {
    e.v(t => Promise.all(["static/chunks/0-u59w~-0y-3c.js", "static/chunks/0w_67x6lu0try.js"].map(t => e.l(t))).then(() => t(56965)))
}, 482195, e => {
    e.v(t => Promise.all(["static/chunks/0c7nn16td5lh1.js", "static/chunks/0w_67x6lu0try.js", "static/chunks/13u8.-xi21jb6.js", "static/chunks/11xz69jfge1rn.js", "static/chunks/022ww7kc3rqtc.css"].map(t => e.l(t))).then(() => t(325952)))
}]);

//# debugId=088a807a-f4dd-ce38-b8f1-f90fa39aa349
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0w7rnni8e7i5e.js.map