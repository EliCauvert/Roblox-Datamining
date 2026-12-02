;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "a671f340-14fa-829c-ba6b-d3e95e7031c2")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 935027, e => {
    "use strict";
    var t = e.i(809804),
        a = e.i(371847),
        r = e.i(865581),
        s = e.i(713639),
        u = e.i(801827),
        i = e.i(116163);
    let l = (0, r.default)(() => e.A(482195), {
            loadableGenerated: {
                modules: [325952]
            },
            ssr: !1,
            loading: () => null
        }),
        n = ["Feature:Messages", "Feature:ProfileBadges"];
    e.s(["default", 0, function() {
        let e = (0, u.useTranslationsInternal)(),
            r = (0, s.useFormatter)(),
            m = (0, a.useMemo)(() => (t, a, r) => {
                let s = t.replaceAll(".", ":"),
                    u = n.find(t => e.has(`${t}.${s}`));
                return u ? e(`${u}.${s}`) : r ?? ""
            }, [e]),
            c = (0, a.useCallback)(e => {
                let {
                    userId: a,
                    altName: r
                } = e;
                return (0, t.jsx)(i.Thumbnail2d, {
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
        return (0, t.jsx)(l, {
            translate: m,
            renderThumbnail: c,
            formatListDate: o,
            formatDetailDate: d
        })
    }])
}, 482195, e => {
    e.v(t => Promise.all(["static/chunks/059-tcboqap4q.js", "static/chunks/0ig0dpt4jbu1p.js", "static/chunks/0xgeb0-8_r.be.js", "static/chunks/0tme9k9a1s5.1.js", "static/chunks/0v84~xjjxkdli.css"].map(t => e.l(t))).then(() => t(325952)))
}]);

//# debugId=a671f340-14fa-829c-ba6b-d3e95e7031c2
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0d87fazqtvrg5.js.map