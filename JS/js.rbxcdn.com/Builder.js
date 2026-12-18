! function() {
    try {
        var o = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        o.SENTRY_RELEASE = {
            id: "8c5cf2be87170425ab242a38f9b8cff6db4aabf0"
        };
        var e = (new o.Error).stack;
        e && (o._sentryDebugIds = o._sentryDebugIds || {}, o._sentryDebugIds[e] = "d317549c-8dfd-4415-bc86-0b484fc8746a", o._sentryDebugIdIdentifier = "sentry-dbid-d317549c-8dfd-4415-bc86-0b484fc8746a")
    } catch (o) {}
}(),
function() {
    "use strict";
    var o = {},
        e = {};

    function t(n) {
        var r = e[n];
        if (void 0 !== r) return r.exports;
        var d = e[n] = {
            exports: {}
        };
        return o[n](d, d.exports, t), d.exports
    }
    t.m = o, t.r = function(o) {
        "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(o, Symbol.toStringTag, {
            value: "Module"
        }), Object.defineProperty(o, "__esModule", {
            value: !0
        })
    }, t.rv = function() {
        return "1.7.12"
    }, t.ruid = "bundler=rspack@1.7.12", ["https://cdn.foundation.roblox.com/current/fonts/builder-sans/BuilderSans-Regular.woff2", "https://cdn.foundation.roblox.com/current/fonts/builder-sans/BuilderSans-Medium.woff2", "https://cdn.foundation.roblox.com/current/fonts/builder-sans/BuilderSans-SemiBold.woff2", "https://cdn.foundation.roblox.com/current/fonts/builder-sans/BuilderSans-Bold.woff2"].map(function(o) {
        return '<link rel="preload" as="font" type="font/woff2" crossorigin href="'.concat(o, '">')
    }).join("")
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "Builder");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/builder-5b398ad51a79b8eb.js.map