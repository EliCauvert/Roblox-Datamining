self.__BUILD_MANIFEST = function(e, s, t, r, a) {
    return {
        __rewrites: {
            afterFiles: [],
            beforeFiles: [{
                has: void 0,
                source: "/58233e5042d5f9285b4970b4c11b217a60cf7cd7/_next/:path+",
                destination: "/_next/:path+"
            }],
            fallback: []
        },
        __routerFilterStatic: {
            numItems: 0,
            errorRate: 1e-4,
            numBits: 0,
            numHashes: null,
            bitArray: []
        },
        __routerFilterDynamic: {
            numItems: e,
            errorRate: 1e-4,
            numBits: e,
            numHashes: null,
            bitArray: []
        },
        "/": [r, a, "static/chunks/pages/index-78f46b5dc7ed9634.js"],
        "/_error": ["static/chunks/pages/_error-5366f00fee9a89ba.js"],
        "/games/start": [r, a, "static/chunks/pages/games/start-8e293688bd0dbaa5.js"],
        sortedPages: ["/", "/_app", "/_error", "/games/start"]
    }
}(0, 1e-4, null, "static/chunks/713-b06911e1eefb5bdf.js", "static/chunks/955-af66d1a93044c2b1.js"), self.__BUILD_MANIFEST_CB && self.__BUILD_MANIFEST_CB();