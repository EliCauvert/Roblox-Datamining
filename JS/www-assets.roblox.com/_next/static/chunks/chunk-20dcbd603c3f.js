;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d8d0bc8c-be33-375b-92fd-a6085acc75cc")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 671050, e => {
    "use strict";
    var s = e.i(809804),
        i = e.i(371847),
        r = e.i(285586),
        t = e.i(152972),
        l = e.i(801827);
    e.s(["ErrorPage", 0, function(e) {
        let {
            error: d,
            errorSource: a
        } = e;
        (0, i.useEffect)(() => {
            (0, r.captureException)(d, null == a ? void 0 : {
                tags: {
                    "error-source": a
                }
            })
        }, [d, a]);
        let o = (0, l.useTranslations)("CommonUI.Messages"),
            n = d instanceof Error ? d.message : "string" == typeof d ? d : void 0;
        return (0, s.jsxs)("div", {
            className: "flex flex-col items-center width-full height-full",
            children: [(0, s.jsx)("h1", {
                className: "text-display-medium padding-medium",
                children: o("Label.Error")
            }), "development" === t.nodeEnv && n ? (0, s.jsx)("pre", {
                className: "text-body-medium padding-medium",
                children: n
            }) : (0, s.jsx)("p", {
                className: "text-body-medium padding-medium",
                children: o("Message.ErrorGeneral")
            })]
        })
    }], 671050)
}, 945329, e => {
    "use strict";
    let s = e.i(671050).ErrorPage;
    e.s(["default", 0, s])
}]);

//# debugId=d8d0bc8c-be33-375b-92fd-a6085acc75cc
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0wxnc_tp8y.a9.js.map