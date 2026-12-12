"use strict";
(() => {
    var Pe = {
            jsError: 0,
            unhandledRejection: 1
        },
        j = {
            unknown: 0,
            hit: 1,
            miss: 2
        };
    var W = {
        prod: {
            clientSettingsHost: "clientsettings.roblox.com",
            settingsFlagsHost: "clientsettingscdn.roblox.com",
            setupCdnBase: "https://setup.rbxcdn.com",
            websiteHost: "www.roblox.com"
        },
        st1: {
            clientSettingsHost: "clientsettings.sitetest1.robloxlabs.com",
            settingsFlagsHost: "clientsettingscdn.sitetest1.robloxlabs.com",
            setupCdnBase: "https://s3.amazonaws.com/setup.sitetest1.robloxlabs.com",
            websiteHost: "www.sitetest1.robloxlabs.com"
        },
        st2: {
            clientSettingsHost: "clientsettings.sitetest2.robloxlabs.com",
            settingsFlagsHost: "clientsettingscdn.sitetest2.robloxlabs.com",
            setupCdnBase: "https://s3.amazonaws.com/setup.sitetest2.robloxlabs.com",
            websiteHost: "www.sitetest2.robloxlabs.com"
        },
        st3: {
            clientSettingsHost: "clientsettings.sitetest3.robloxlabs.com",
            settingsFlagsHost: "clientsettingscdn.sitetest3.robloxlabs.com",
            setupCdnBase: "https://s3.amazonaws.com/setup.sitetest3.robloxlabs.com",
            websiteHost: "www.sitetest3.robloxlabs.com"
        }
    };

    function qe(e) {
        return typeof e == "string" && Object.prototype.hasOwnProperty.call(W, e)
    }

    function Je(e) {
        let t = e.trim().toLowerCase();
        return t === "" || t === "live" || t === "production"
    }
    var vt = {
            0: "",
            1: "Windows",
            2: "macOS",
            3: "iOS",
            4: "Android",
            5: "Linux",
            6: "Chrome OS"
        },
        Et = {
            Chrome: "Google Chrome",
            Chromium: "Chromium",
            Edg: "Microsoft Edge",
            Opera: "Opera",
            SamsungInternet: "Samsung Internet"
        };

    function ne(e) {
        return (e ?? "").replace(/[^A-Za-z0-9 ._-]/g, "").trim()
    }

    function V(e, t) {
        return e.match(t)?.[1] ?? ""
    }
    async function St(e) {
        if (!e?.getHighEntropyValues) return {};
        let t;
        try {
            let n = new Promise(r => {
                    t = setTimeout(() => r({}), 500)
                }),
                o = e.getHighEntropyValues(["model", "platformVersion", "fullVersionList"]);
            return await Promise.race([o, n])
        } catch (n) {
            return console.warn("[host-info] Client Hints unavailable", n), {}
        } finally {
            clearTimeout(t)
        }
    }

    function ze(e, t, n, o) {
        return /Android/i.test(t) || /Android/i.test(e) ? 4 : /iPhone|iPad|iPod/i.test(t) || /iPhone|iPad|iPod/i.test(e) || n === "MacIntel" && o > 1 ? 3 : /Windows/i.test(t) || /Windows NT/i.test(e) ? 1 : /Chrome OS|CrOS/i.test(t) || /CrOS/i.test(e) ? 6 : /Mac/i.test(t) || /Mac OS X/i.test(e) ? 2 : /Linux/i.test(t) || /Linux/i.test(e) ? 5 : 0
    }

    function Ke() {
        let e = navigator,
            t = e.platform || "",
            n = e.userAgentData?.platform || t;
        return ze(e.userAgent || "", n, t, e.maxTouchPoints || 0)
    }

    function Pt(e, t) {
        switch (t) {
            case 4:
                return V(e, /Android ([\d.]+)/);
            case 3:
                return V(e, /OS ([\d_]+) like Mac OS X/).replace(/_/g, ".");
            case 1:
                return V(e, /Windows NT ([\d.]+)/);
            case 6:
                return V(e, /CrOS \S+ ([\d.]+)/);
            case 2:
                return V(e, /Mac OS X ([\d_.]+)/).replace(/_/g, ".");
            case 5:
            case 0:
                return ""
        }
    }

    function _t(e) {
        let t = V(e, /Android [^;)]*;\s*([^;)]+?)(?: Build\/[^;)]*)?\)/);
        return t === "K" ? "" : t
    }

    function Ct(e, t) {
        let n;
        return (n = e.match(/SamsungBrowser\/([\d.]+)/)) ? ["SamsungInternet", n[1]] : (n = e.match(/(?:OPR|Opera|OPX)\/([\d.]+)/)) ? ["Opera", n[1]] : (n = e.match(/Edg(?:A|iOS)?\/([\d.]+)/)) ? ["Edg", n[1]] : (n = e.match(/(?:Firefox|FxiOS)\/([\d.]+)/)) ? ["Firefox", n[1]] : (n = e.match(/Chromium\/([\d.]+)/)) ? ["Chromium", n[1]] : (n = e.match(/(?:Chrome|CriOS)\/([\d.]+)/)) ? [t.includes("Chromium") && !t.includes("Google Chrome") ? "Chromium" : "Chrome", n[1]] : (n = e.match(/Version\/([\d.]+).*Safari/)) ? ["Safari", n[1]] : ["", ""]
    }
    var It = {
        hostOS: 0,
        osName: "",
        osVersion: "",
        deviceModel: "",
        browserName: "",
        browserVersion: "",
        mobile: !1,
        screenWidthDip: 0,
        screenHeightDip: 0,
        screenWidthPx: 0,
        screenHeightPx: 0,
        dpi: 0
    };
    async function Lt(e) {
        let t = e.userAgent || "",
            n = e.userAgentData,
            o = e.platform || "",
            r = await St(n),
            i = r.platform || n?.platform || o,
            l = ze(t, i, o, e.maxTouchPoints || 0),
            c = l !== 0 && r.platformVersion || Pt(t, l),
            s = r.model || (l === 4 ? _t(t) : ""),
            [u, f] = Ct(t, (n?.brands ?? []).map(C => C.brand)),
            b = Et[u],
            P = r.fullVersionList?.find(C => C.brand === b)?.version,
            L = window.devicePixelRatio || 0,
            U = screen.width || 0,
            k = screen.height || 0;
        return {
            hostOS: l,
            osName: vt[l],
            osVersion: ne(c),
            deviceModel: ne(s),
            browserName: u,
            browserVersion: ne(P || f),
            mobile: r.mobile ?? n?.mobile ?? /Mobi/i.test(t),
            screenWidthDip: U,
            screenHeightDip: k,
            screenWidthPx: Math.round(U * L),
            screenHeightPx: Math.round(k * L),
            dpi: Math.round(96 * L)
        }
    }
    var Xe = {
        gpuVendor: "",
        gpuRenderer: ""
    };

    function kt() {
        let e = document.createElement("canvas").getContext("webgl2");
        if (!e) return Xe;
        try {
            let t = e.getExtension("WEBGL_debug_renderer_info"),
                n = e.getParameter(t ? t.UNMASKED_VENDOR_WEBGL : e.VENDOR),
                o = e.getParameter(t ? t.UNMASKED_RENDERER_WEBGL : e.RENDERER);
            return {
                gpuVendor: ne(String(n ?? "")),
                gpuRenderer: ne(String(o ?? ""))
            }
        } finally {
            e.getExtension("WEBGL_lose_context")?.loseContext()
        }
    }
    async function Ye() {
        let e = navigator,
            t = It;
        try {
            t = await Lt(e)
        } catch (o) {
            console.warn("[host-info] parsing failed; reporting empty values", o)
        }
        let n = Xe;
        try {
            n = kt()
        } catch (o) {
            console.warn("[host-info] GPU query failed; reporting empty values", o)
        }
        return {
            ...t,
            ...n,
            memoryMB: Math.round((e.deviceMemory || 0) * 1024),
            cpuLogicalCount: e.hardwareConcurrency || 0
        }
    }
    var Rt = "WebClientApp",
        Tt = {
            4: "AndroidWebClientApp",
            3: "iOSWebClientApp",
            1: "WindowsWebClientApp",
            2: "MacWebClientApp"
        };
    async function Qe(e, t) {
        let n = {
            applicationSettings: {}
        };
        e in W || console.error(`[ClientSettings] Unknown server environment "${e}" \u2014 defaulting to production flags`);
        let o = e in W ? W[e] : W.prod,
            r = Tt[Ke()] ?? Rt,
            i = `/v2/settings/application/${r}`,
            l = t !== null && !Je(t) ? `${i}/bucket/${encodeURIComponent(t)}` : i,
            c = `https://${o.settingsFlagsHost}${l}`,
            s = `${o.settingsFlagsHost} (${r}, ${e}, ${t||"production"})`;
        try {
            let u = await fetch(c);
            if (u.ok) {
                let f = await u.json();
                if (f?.applicationSettings) return console.log(`[Flags] Fetched ${Object.keys(f.applicationSettings).length} preloaded flag(s) from ${s}`), f;
                console.warn(`[Flags] ${s} returned no applicationSettings; using engine defaults`)
            } else console.warn(`[Flags] ${s} HTTP ${u.status}; using engine defaults`)
        } catch (u) {
            console.warn(`[Flags] ${s} fetch failed; using engine defaults:`, u)
        }
        return n
    }
    var At = ["_PlaceFilter", "_UniverseFilter", "_DataCenterFilter"],
        me = null,
        Ze = new Set;

    function et(e) {
        me = {
            ...e.applicationSettings
        }
    }

    function Mt(e) {
        if (me === null) throw new Error(`[FastFlags] ${e} read before initFastFlags`);
        if (!Ze.has(e)) {
            Ze.add(e);
            for (let t of At)`${e}${t}` in me && console.warn(`[FastFlags] ${e}${t} is ignored by the frontend; ${e} uses only its unfiltered value`)
        }
        return me[e]
    }

    function E(e) {
        let t = `FFlag${e}`;
        return () => {
            let n = Mt(t);
            return n === "true" || n === "True"
        }
    }
    var tt = "rbxIxpSettings.v1";

    function nt(e) {
        let t = null;
        try {
            t = localStorage.getItem(tt)
        } catch (n) {
            console.warn("[IXP] Could not read the IXP cache:", n)
        }
        t && (e.set_cached_ixp_settings(t), console.log(`[IXP] Loaded cached IXP settings (${t.length} bytes)`))
    }

    function ot(e) {
        try {
            localStorage.setItem(tt, e)
        } catch (t) {
            console.warn("[IXP] Could not write the IXP cache:", t)
        }
    }
    var ge = "rbx.sessionExit.";
    var it = !1;

    function Wt(e) {
        return e === "tabClose" || e === "menuExit" || it && e === "tabHidden"
    }
    var st = "tabClose",
        _e = !1,
        Ce = !1,
        Ie = null;

    function rt(e) {
        return e instanceof WebAssembly.RuntimeError || e instanceof ErrorEvent
    }

    function q() {
        _e = !0, Ie?.()
    }

    function Ft() {
        return typeof crypto < "u" && typeof crypto.randomUUID == "function" ? crypto.randomUUID() : `${Date.now().toString(36)}-${Math.random().toString(36).slice(2,12)}`
    }

    function at(e) {
        let t = [];
        for (let n = 0; n < e.length; n++) {
            let o = e.key(n);
            o?.startsWith(ge) && t.push(o)
        }
        return t
    }

    function Ut(e) {
        let t = {},
            n = Date.now();
        for (let o of at(e)) {
            let r = null;
            try {
                r = JSON.parse(e.getItem(o) ?? "null")
            } catch {
                r = null
            }
            if (!r || !Wt(r.reason) || typeof r.t != "number" || n - r.t > 2592e6) {
                e.removeItem(o);
                continue
            }
            t[o.slice(ge.length)] = r.reason
        }
        return t
    }

    function Le() {
        try {
            let e = window.localStorage;
            for (let t of at(e)) e.removeItem(t)
        } catch (e) {
            console.warn("[session-exit-marker] failed to clear session exit markers:", e)
        }
    }

    function lt() {
        Ce = !0, Le()
    }

    function ct(e = !1) {
        it = e;
        let t = Ft(),
            n = ge + t,
            o;
        try {
            o = window.localStorage
        } catch (s) {
            return console.warn("[session-exit-marker] localStorage unavailable; tab closes will be inferred as crashes:", s), {
                sessionTrackingId: t,
                priorSessionExitsJson: "{}"
            }
        }
        let r = {};
        try {
            r = Ut(o)
        } catch (s) {
            console.warn("[session-exit-marker] failed to read prior session markers:", s)
        }
        window.__clearSessionExitMarker = s => {
            try {
                o.removeItem(ge + s)
            } catch {}
        }, window.addEventListener("error", s => {
            rt(s.error) && q()
        }), window.addEventListener("unhandledrejection", s => {
            rt(s.reason) && q()
        });
        let i = !1,
            l = !1,
            c = s => {
                try {
                    o.setItem(n, JSON.stringify({
                        reason: s,
                        t: Date.now()
                    }))
                } catch (u) {
                    console.warn("[session-exit-marker] failed to write exit marker:", u)
                }
            };
        if (window.addEventListener("pagehide", () => {
                l = !0, !(_e || Ce) && (i = !1, c(st))
            }), Ie = () => {
                if (i) {
                    i = !1;
                    try {
                        o.removeItem(n)
                    } catch {}
                }
            }, e) {
            let s = () => {
                if (document.visibilityState === "hidden") {
                    if (l || _e || Ce || i) return;
                    i = !0, c("tabHidden")
                } else l || Ie?.()
            };
            document.addEventListener("visibilitychange", s), s()
        }
        return window.addEventListener("pageshow", s => {
            if (s.persisted) {
                l = !1, i = !1;
                try {
                    o.removeItem(n)
                } catch {}
            }
        }), {
            sessionTrackingId: t,
            priorSessionExitsJson: JSON.stringify(r)
        }
    }

    function dt() {
        st = "menuExit"
    }
    var ut = "wasmhostconfigchange";
    var Ht = E("RenderWebGpuTextureCompressionUnaligned"),
        Ot = E("RenderWebGpuDepth32FloatStencil8"),
        Nt = E("RenderWebGpuDepthClipControl"),
        Bt = E("RenderWebGpuFloat32Blendable");
    async function mt() {
        console.info("[WebGPU] Requesting high-performance adapter");
        let e = navigator.gpu;
        if (!e) throw new Error("WebGPU is unavailable in this browser.");
        let t = await e.requestAdapter({
            powerPreference: "high-performance"
        });
        if (!t) throw new Error("The browser did not provide a WebGPU adapter.");
        if (console.info("[WebGPU] Adapter features:", [...t.features].sort().join(", ")), !t.features.has("texture-compression-bc") && !t.features.has("texture-compression-etc2")) throw new Error("WebGPU requires BC or ETC2 texture compression.");
        let n = ["texture-compression-bc", "texture-compression-bc-sliced-3d", "texture-compression-etc2", "texture-compression-astc", "texture-formats-tier1", "rg11b10ufloat-renderable", "float32-filterable", "timestamp-query"];
        Ht() && n.push("texture-compression-unaligned"), Ot() && n.push("depth32float-stencil8"), Nt() && n.push("depth-clip-control"), Bt() && n.push("float32-blendable");
        let o = n.filter(i => t.features.has(i) && (i !== "texture-compression-bc-sliced-3d" || t.features.has("texture-compression-bc")));
        console.info("[WebGPU] Feature query:", n.map(i => `${i}=${t.features.has(i)}`).join(", ")), console.info("[WebGPU] Requesting device features:", o.join(", "));
        let r = await t.requestDevice({
            requiredFeatures: o
        });
        return console.info("[WebGPU] Device initialized with features:", [...r.features].sort().join(", ")), r
    }

    function gt(e) {
        let t = new URLSearchParams(e),
            n = {},
            o = t.get("renderer")?.toLowerCase();
        o === "webgl" || o === "webgpu" ? n.renderer = o : o !== void 0 && console.warn(`[RenderQueryParams] Ignoring renderer="${o}"; expected webgl or webgpu`);
        let r = t.get("framePacing")?.toLowerCase();
        return r === "original" || r === "60" || r === "auto" ? n.framePacing = r : r !== void 0 && console.warn(`[RenderQueryParams] Ignoring framePacing="${r}"; expected original, 60 or auto`), n
    }
    var ke = [250, 500, 1e3, 2e3],
        Dt = 600,
        oe = new URLSearchParams(window.location.search).get("errorPromptModal") !== "0",
        Re = 1;

    function Te(e, t, n) {
        let o = new URL(e.includes("://") ? e : `https://${e}`),
            r = o.hostname.split(".");
        return r[0] === "www" ? r[0] = t : r.unshift(t), o.hostname = r.join("."), o.pathname = n, o.search = "", o.hash = "", o.href
    }

    function $t(e, t) {
        return new Promise((n, o) => {
            let r = window.setTimeout(n, e);
            t.addEventListener("abort", () => {
                window.clearTimeout(r), o(new DOMException("Loading screen request cancelled", "AbortError"))
            }, {
                once: !0
            })
        })
    }
    var fe = class {
        constructor() {
            this.root = document.getElementById("loading-overlay");
            this.background = document.getElementById("loading-background-image");
            this.icon = document.getElementById("loading-experience-icon");
            this.iconShell = document.getElementById("loading-icon-shell");
            this.title = document.getElementById("loading-experience-title");
            this.creator = document.getElementById("loading-experience-creator");
            this.verifiedBadge = document.getElementById("loading-verified-badge");
            this.status = document.getElementById("status");
            this.errorPanel = document.querySelector(".loading-error-panel");
            this.errorTitle = document.getElementById("loading-error-title");
            this.errorMessage = document.getElementById("loading-error-message");
            this.errorCode = document.getElementById("loading-error-code");
            this.errorLeaveButton = document.getElementById("loading-error-leave");
            this.cancelButton = document.getElementById("loading-cancel");
            this.abortController = new AbortController;
            this.loadPromise = null;
            this.dismissAnimationFrame = null;
            this.dismissTimeout = null;
            this.dismissed = !1;
            this.hiddenAfterSuccess = !1;
            this.experienceLoaded = !1;
            this.statusPriority = 0;
            this.failureSourcePriority = -1;
            let t = () => {
                window.close(), window.location.replace("about:blank")
            };
            this.cancelButton?.addEventListener("click", t), this.errorLeaveButton?.addEventListener("click", t)
        }
        prepare(t) {
            this.failureSourcePriority = -1, this.statusPriority = 0, this.dismissed = !1, this.hiddenAfterSuccess = !1, this.experienceLoaded = !1, this.cancelPendingDismissal(), this.root && (this.setRootHidden(!1), this.root.classList.remove("loading-failed", "loading-exiting"), this.root.setAttribute("aria-label", "Loading Roblox"), this.root.setAttribute("aria-busy", "true")), this.errorPanel && (this.errorPanel.hidden = !0), this.errorMessage && (this.errorMessage.textContent = ""), this.errorCode && (this.errorCode.textContent = ""), this.title && (this.title.textContent = t ? "Joining experience" : "Roblox")
        }
        setStatus(t) {
            this.setStatusWithPriority(t, 0)
        }
        setEngineStatus(t) {
            this.setStatusWithPriority(t, 1)
        }
        clearEngineStatus() {
            this.clearStatusWithPriority(1)
        }
        setStatusWithPriority(t, n) {
            let o = t.trim();
            !o || !this.status || n < this.statusPriority || (this.statusPriority = n, this.status.textContent = o, this.status.removeAttribute("aria-valuenow"), this.status.removeAttribute("title"))
        }
        clearStatus() {
            this.clearStatusWithPriority(0)
        }
        clearStatusWithPriority(t) {
            !this.status || t < this.statusPriority || this.statusPriority === 2 || (this.statusPriority = 0, this.status.textContent = "", this.status.removeAttribute("aria-valuenow"))
        }
        setDownloadProgress(t, n) {
            let o = r => (r / 1048576).toFixed(1);
            this.setStatus(n > 0 ? `Downloading Roblox\u2026 ${o(t)} / ${o(n)} MB (${Math.round(t/n*100)}%)` : `Downloading Roblox\u2026 ${o(t)} MB`), this.status && this.statusPriority === 0 && n > 0 && this.status.setAttribute("aria-valuenow", String(Math.round(t / n * 100)))
        }
        showFailure(t) {
            this.showFailureDetails(t, null, "browser", Re)
        }
        showEngineFailure(t) {
            let n = t.source === "gui-service" ? 3 : 2;
            this.showFailureDetails(t.message || "Unable to join the experience.", t.errorCode, t.source, n, t.statusCode)
        }
        loadExperience(t, n) {
            return this.loadPromise ? this.loadPromise : (this.loadPromise = this.loadExperienceData(t, n).catch(o => {
                o instanceof DOMException && o.name === "AbortError" || console.warn("[LoadingScreen] Experience presentation data unavailable:", o)
            }), this.loadPromise)
        }
        dismiss() {
            this.dismissed || this.hasEngineFailure() || (this.dismissed = !0, this.abortController.abort(), this.cancelPendingDismissal(), this.root?.setAttribute("aria-busy", "false"), this.root?.classList.add("loading-exiting"), this.dismissTimeout = window.setTimeout(() => {
                this.dismissTimeout = null, this.hiddenAfterSuccess = !0, this.setRootHidden(!0)
            }, Dt))
        }
        dismissAfterRenderedFrame() {
            this.experienceLoaded = !0, !(this.dismissed || this.dismissAnimationFrame !== null || this.hasEngineFailure()) && (this.dismissAnimationFrame = window.requestAnimationFrame(() => {
                this.dismissAnimationFrame = window.requestAnimationFrame(() => {
                    this.dismissAnimationFrame = null, this.dismiss()
                })
            }))
        }
        showFailureDetails(t, n, o, r, i = null) {
            if (this.hiddenAfterSuccess || r < this.failureSourcePriority || this.experienceLoaded && r <= Re) return;
            this.failureSourcePriority = r, this.statusPriority = 2, this.dismissed = !1, this.cancelPendingDismissal();
            let l = n !== null && Number.isInteger(n) && n > 0,
                c = t.trim() || "Unable to join the experience.",
                s = l ? `${c}
Error Code: ${n}` : c;
            this.status && (this.status.textContent = s, this.status.removeAttribute("aria-valuenow"), this.status.title = [`Source: ${o}`, ...i !== null ? [`Join status: ${i}`] : []].join("; ")), oe && this.errorTitle && (this.errorTitle.textContent = o === "teleport" ? "Teleport Failed" : o === "browser" ? "Error" : "Join Error"), oe && this.errorMessage && (this.errorMessage.textContent = c), oe && this.errorCode && (this.errorCode.textContent = o === "browser" ? "" : `(Error Code: ${l?n:-1})`), this.errorPanel && (this.errorPanel.hidden = !oe), this.root && (this.setRootHidden(!1), this.root.classList.remove("loading-exiting"), this.root.classList.toggle("loading-failed", oe), this.root.setAttribute("aria-label", "Unable to join Roblox"), this.root.setAttribute("aria-busy", "false"))
        }
        hasEngineFailure() {
            return this.failureSourcePriority > Re
        }
        setRootHidden(t) {
            this.root && (this.root.hidden = t, this.root.style.display = t ? "none" : "")
        }
        cancelPendingDismissal() {
            this.dismissAnimationFrame !== null && (window.cancelAnimationFrame(this.dismissAnimationFrame), this.dismissAnimationFrame = null), this.dismissTimeout !== null && (window.clearTimeout(this.dismissTimeout), this.dismissTimeout = null)
        }
        async loadExperienceData(t, n) {
            let o = Te(n.robloxBaseUrl, "economy", `/v2/assets/${t}/details`),
                r = Te(n.robloxBaseUrl, "apis", `/universes/v1/places/${t}/universe`),
                i = this.fetchJson(o, n).then(c => this.applyProductInfo(c)),
                l = this.fetchJson(r, n).then(async c => {
                    if (typeof c.universeId != "number" || c.universeId <= 0) return;
                    let s = Te(n.robloxBaseUrl, "thumbnails", "/"),
                        u = new URL("/v1/games/icons", s);
                    u.search = new URLSearchParams({
                        universeIds: String(c.universeId),
                        returnPolicy: "PlaceHolder",
                        size: "256x256",
                        format: "Png",
                        isCircular: "false"
                    }).toString();
                    let f = new URL("/v1/games/multiget/thumbnails", s);
                    f.search = new URLSearchParams({
                        universeIds: String(c.universeId),
                        countPerUniverse: "1",
                        defaults: "true",
                        size: "768x432",
                        format: "Png",
                        isCircular: "false"
                    }).toString(), await Promise.all([this.reportPresentationFailure("experience icon", this.fetchThumbnailUrl(u.href, n, b => b.data?.[0]).then(b => this.applyImage(this.icon, this.iconShell, b))), this.reportPresentationFailure("experience background", this.fetchThumbnailUrl(f.href, n, b => b.data?.[0]?.thumbnails?.[0]).then(b => this.applyImage(this.background, this.background?.parentElement ?? null, b)))])
                });
            await Promise.all([this.reportPresentationFailure("experience details", i), this.reportPresentationFailure("experience artwork", l)])
        }
        async fetchJson(t, n) {
            let o = n.proxy ? n.proxy.url(t) : t,
                r = await fetch(o, {
                    credentials: "include",
                    signal: this.abortController.signal,
                    ...n.proxy ? {
                        headers: n.proxy.authHeaders()
                    } : {}
                });
            if (!r.ok) throw new Error(`${new URL(t).hostname} returned HTTP ${r.status}`);
            return r.json()
        }
        async fetchThumbnailUrl(t, n, o) {
            for (let r = 0; r <= ke.length; ++r) {
                let i = o(await this.fetchJson(t, n));
                if (i?.state === "Completed" && typeof i.imageUrl == "string") return i.imageUrl;
                if (i?.state !== "Pending" || r === ke.length) throw new Error(`${new URL(t).pathname} returned thumbnail state ${String(i?.state)}`);
                await $t(ke[r], this.abortController.signal)
            }
            return null
        }
        applyProductInfo(t) {
            this.title && typeof t.Name == "string" && t.Name && (this.title.textContent = t.Name);
            let n = t.Creator?.Name;
            this.creator && typeof n == "string" && n && (this.creator.textContent = n, this.creator.hidden = !1), this.verifiedBadge && t.Creator?.HasVerifiedBadge === !0 && (this.verifiedBadge.hidden = !1)
        }
        applyImage(t, n, o) {
            !t || !n || !o || (t.addEventListener("load", () => {
                n.classList.add("loading-image-ready")
            }, {
                once: !0
            }), t.addEventListener("error", () => {
                console.warn(`[LoadingScreen] Browser rejected image ${o}`), t.removeAttribute("src")
            }, {
                once: !0
            }), t.src = o)
        }
        async reportPresentationFailure(t, n) {
            try {
                await n
            } catch (o) {
                if (o instanceof DOMException && o.name === "AbortError") throw o;
                console.warn(`[LoadingScreen] Failed to load ${t}:`, o)
            }
        }
    };
    var Ae = `rbxfsindex 1
`;

    function ft(e) {
        let t = new TextDecoder;
        if (t.decode(e.subarray(0, Ae.length)) !== Ae) throw new Error("WebClient.fsindex.txt: unsupported header");
        let n = [],
            o = new Uint8Array(0),
            r = Ae.length,
            i = c => {
                let s = e.indexOf(c, r);
                if (s < 0) throw new Error("WebClient.fsindex.txt: truncated line");
                let u = e.subarray(r, s);
                return r = s + 1, u
            },
            l = c => {
                let s = t.decode(c);
                if (!/^[0-9]+$/.test(s)) throw new Error("WebClient.fsindex.txt: malformed line");
                return Number(s)
            };
        for (; r < e.length;) {
            let c = l(i(9)),
                s = i(9);
            if (s.includes(10)) throw new Error("WebClient.fsindex.txt: malformed line");
            let u = l(i(10));
            if (c > o.length) throw new Error("WebClient.fsindex.txt: malformed line");
            let f = new Uint8Array(c + s.length);
            f.set(o.subarray(0, c)), f.set(s, c), n.push({
                path: t.decode(f),
                size: u
            }), o = f
        }
        return n
    }

    function Gt(e, t) {
        if (t === null) return;
        let n = Number(t);
        if (Number.isSafeInteger(n) && n > 0) return n;
        console.warn(`[LaunchParams] Ignoring ${e}="${t}"; expected a positive integer`)
    }

    function Me(e, t) {
        let n = new URLSearchParams(e),
            o = s => n.get(s) || void 0,
            r = Gt("userId", n.get("userId"));
        if (t === void 0 && r === void 0) return {};
        let i = {
                userId: r?.toString(),
                launchData: o("launchData")
            },
            l = {
                gameInstanceId: o("gameInstanceId"),
                accessCode: o("accessCode"),
                linkCode: o("linkCode") ?? o("privateServerLinkCode")
            };
        t !== void 0 ? Object.assign(i, l) : Object.values(l).some(s => s !== void 0) && console.warn("[LaunchParams] Ignoring server parameters without a placeId; following userId");
        let c = {};
        for (let [s, u] of Object.entries(i)) u !== void 0 && (c[s] = u);
        return Object.keys(c).length === 0 ? {
            userId: r
        } : (t !== void 0 && (c.placeId = t.toString()), {
            userId: r,
            launchJson: JSON.stringify(c)
        })
    }
    Error.stackTraceLimit = 1 / 0;
    var jt = E("WasmPreferWebGPU"),
        Vt = E("WebClientRenderQueryParams"),
        pt = E("WebClientDeepLinkLaunchParams"),
        qt = E("WebClientStartRealtimeOnStartup"),
        We = E("WebSessionTrackingPersistence2"),
        Jt = E("WebPurgeSessionTrackingWhenDisabled"),
        zt = E("WebSessionTrackingHiddenTabExit"),
        Fe = E("WASMWebKeyboardRefactor"),
        Kt = Ye(),
        h = new fe;
    window.__onEngineLoadingStatus = e => {
        e.kind === "failure" ? (console.error("[LoadingScreen] Engine failure:", e), h.showEngineFailure(e)) : e.message.trim() ? h.setEngineStatus(e.message) : h.clearEngineStatus()
    };

    function Ne() {
        return navigator.userAgent.includes("Android")
    }
    if (!Ne()) document.querySelector("#canvas").classList.add("fullscreencanvas");
    else {
        let e = document.createElement("meta");
        e.name = "viewport", e.content = "width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0", document.getElementsByTagName("head")[0].appendChild(e), document.querySelector("#canvas").classList.add("mobilecanvas")
    }
    var D = (() => {
            let e = window.__wasmLoaderContext;
            if (!e) throw new Error("window.__wasmLoaderContext is missing; WasmPlayer.js must be loaded by WasmLoader.js");
            return e
        })(),
        B = D.engineBase,
        ht = qe(D.server) ? D.server : "prod",
        S = window.__wasmDevSettings,
        Be = window.location.origin,
        Xt = "roblox-webclient-active",
        re = "roblox-webclient-active-tab-v1";

    function Yt() {
        return typeof crypto.randomUUID == "function" ? crypto.randomUUID() : `${Date.now().toString(36)}-${Math.random().toString(36).slice(2)}`
    }

    function Ue(e) {
        if (e === null) return null;
        try {
            let t = JSON.parse(e);
            return typeof t.ownerId != "string" ? null : {
                ownerId: t.ownerId
            }
        } catch {
            return null
        }
    }

    function Qt() {
        let e = document.getElementById("loading-overlay");
        e?.classList.add("tab-lock-contended"), e?.setAttribute("aria-busy", "false"), document.getElementById("canvas")?.classList.add("tab-lock-contended");
        let t = document.getElementById("status");
        t && (t.textContent = "Roblox is already running in another tab. Close that tab, then reload this one.")
    }
    async function Zt() {
        return "locks" in navigator ? new Promise(e => {
            let t = !1,
                n = o => {
                    t || (t = !0, e(o))
                };
            navigator.locks.request(Xt, {
                ifAvailable: !0
            }, o => {
                if (o === null) {
                    n("contended");
                    return
                }
                let r, i = new Promise(l => {
                    r = l
                });
                return n({
                    release: r
                }), i
            }).catch(o => {
                console.warn("[WasmPlayer] navigator.locks failed; trying localStorage lease:", o), n(null)
            })
        }) : null
    }

    function en() {
        let e;
        try {
            if (e = window.localStorage, Ue(e.getItem(re)) !== null) return {
                kind: "contended"
            }
        } catch (r) {
            return console.warn("[WasmPlayer] localStorage is unavailable for tab coordination:", r), {
                kind: "unavailable"
            }
        }
        let t = Yt(),
            n = !1,
            o = () => {
                if (!n) {
                    n = !0;
                    try {
                        Ue(e.getItem(re))?.ownerId === t && e.removeItem(re)
                    } catch (r) {
                        console.warn("[WasmPlayer] Failed to release localStorage tab lock:", r)
                    }
                }
            };
        try {
            if (e.setItem(re, JSON.stringify({
                    ownerId: t
                })), Ue(e.getItem(re))?.ownerId !== t) return {
                kind: "contended"
            }
        } catch (r) {
            return console.warn("[WasmPlayer] Failed to acquire localStorage tab lock:", r), {
                kind: "unavailable"
            }
        }
        return window.addEventListener("pagehide", o, {
            once: !0
        }), {
            kind: "acquired",
            lease: {
                release: o
            },
            mechanism: "local-storage"
        }
    }
    async function tn() {
        let e = await Zt();
        return e === "contended" ? {
            kind: "contended"
        } : e !== null ? {
            kind: "acquired",
            lease: e,
            mechanism: "navigator-locks"
        } : en()
    }
    var nn = "/v1/locales/user-localization-locus-supported-locales";

    function on(e) {
        let t = new URL(e.includes("://") ? e : `https://${e}`),
            n = t.hostname.split(".");
        return n[0] === "www" ? n[0] = "locale" : n[0] !== "locale" && n.unshift("locale"), t.hostname = n.join("."), t.pathname = nn, t.search = "", t.hash = "", t.href
    }

    function bt(e) {
        if (typeof e != "object" || e === null) return "";
        let t = e.locale;
        return typeof t == "string" ? t.trim() : ""
    }
    async function rn(e, t) {
        let n = on(e),
            o = t ? t.url(n) : n;
        try {
            let r = await fetch(o, {
                credentials: "include",
                ...t ? {
                    headers: t.authHeaders()
                } : {}
            });
            if (!r.ok) throw new Error(`HTTP ${r.status}`);
            let i = await r.json(),
                l = {
                    robloxLocaleId: bt(i.generalExperience),
                    gameLocaleId: bt(i.ugc)
                };
            if (!l.robloxLocaleId) throw new Error("response did not contain generalExperience.locale");
            return console.log(`[Locale] Account locales loaded: Roblox=${l.robloxLocaleId}, UGC=${l.gameLocaleId||"<fallback>"}`), l
        } catch (r) {
            return console.warn("[Locale] Account locale fetch failed; engine defaults will be used:", r), {
                robloxLocaleId: "",
                gameLocaleId: ""
            }
        }
    }

    function sn(e) {
        let n = `; ${document.cookie}`.split(`; ${e}=`);
        return n.length === 2 ? n.pop()?.split(";").shift() ?? null : null
    }
    var an = "RBXEventTrackerV2",
        ln = (() => {
            let e = sn(an);
            return e == null ? null : new URLSearchParams(e).get("browserid")
        })();
    console.log(`Loading WasmPlayer: Engine Base URL is ${B}, channel ${D.channel??"<none>"}`);
    console.log(`Loading WasmPlayer: Page Base URL is ${Be}`);
    var De = `${B}/WebClient.js`,
        cn = (() => {
            let e = new URL(D.workerStubUrl ?? `${Be}/stub.js`);
            return e.searchParams.set("src", De), e.href
        })(),
        pe = {
            fileLocations: {
                "WebClient.js": De,
                "WebClient.wasm": `${B}/WebClient.wasm`,
                "WebClient.fsindex.txt": `${B}/WebClient.fsindex.txt`,
                "audio-processor-fast.js": `${B}/audio-processor-fast.js`,
                "stub.js": cn
            }
        },
        ie = e => {
            let t = new URL(De).origin;
            return e == "stub.js" && Be == t && (console.log("Redirecting WebWorker to primary script"), e = "WebClient.js"), console.log(`${e} ${pe.fileLocations[e]}`), pe.fileLocations[e]
        },
        He = null,
        Oe = null,
        dn = [".br", ".gz", ""],
        wt = [0, 97, 115, 109];
    async function un(e) {
        let t = [],
            n = 0;
        for (; n < wt.length;) {
            let {
                done: i,
                value: l
            } = await e.read();
            if (i) break;
            t.push(l), n += l.length
        }
        let o = new Uint8Array(n),
            r = 0;
        for (let i of t) o.set(i, r), r += i.length;
        return o
    }
    async function mn(e) {
        let t;
        for (let n of dn) {
            let o = `${e}${n}`;
            try {
                console.log(`[wasm] requesting ${o}`);
                let r = await fetch(o);
                if (!r.ok || !r.body) throw r.body?.cancel(), new Error(`HTTP ${r.status}`);
                let i = r.body.getReader(),
                    l = await un(i);
                if (!wt.every((s, u) => l[u] === s)) throw i.cancel(), new Error(`not decoded to WASM (Content-Encoding: ${r.headers.get("Content-Encoding")??"<absent or not exposed>"})`);
                let c = new ReadableStream({
                    start(s) {
                        s.enqueue(l)
                    },
                    async pull(s) {
                        let {
                            done: u,
                            value: f
                        } = await i.read();
                        u ? s.close() : s.enqueue(f)
                    },
                    cancel(s) {
                        return i.cancel(s)
                    }
                });
                return console.log(`[wasm] using ${o} (HTTP ${r.status}, Content-Encoding: ${r.headers.get("Content-Encoding")??"<absent or not exposed>"}, Content-Length: ${r.headers.get("Content-Length")??"<absent>"})`), {
                    url: o,
                    precompressed: n !== "",
                    resp: r,
                    body: c
                }
            } catch (r) {
                console.warn(`[wasm] skipping ${o}: ${r instanceof Error?r.message:r}`), t = r
            }
        }
        throw new Error(`WebClient.wasm fetch failed: ${t instanceof Error?t.message:t}`)
    }

    function xt(e) {
        return (async () => {
            let {
                url: t,
                precompressed: n,
                resp: o,
                body: r
            } = await mn(e);
            Oe = t;
            let i = n || o.headers.get("Content-Encoding") ? 0 : Number(o.headers.get("Content-Length")) || 0,
                l = 0,
                c = !1,
                s = 0,
                u = () => {
                    c || (i && l > i && (i = 0), h.setDownloadProgress(l, i), s = requestAnimationFrame(u))
                };
            s = requestAnimationFrame(u);
            let f = new TransformStream({
                    transform(P, L) {
                        l += P.length, L.enqueue(P)
                    }
                }),
                b = new Response(r.pipeThrough(f), {
                    headers: {
                        "Content-Type": "application/wasm"
                    }
                });
            try {
                return await WebAssembly.compileStreaming(b)
            } finally {
                c = !0, cancelAnimationFrame(s), h.clearStatus()
            }
        })()
    }

    function gn() {
        if (!Oe) return j.unknown;
        let e = performance.getEntriesByName(new URL(Oe, document.baseURI).href, "resource")[0];
        return !e || e.responseStart === 0 || e.decodedBodySize === 0 ? j.unknown : e.deliveryType === "cache" ? j.hit : e.deliveryType === "" ? j.miss : j.unknown
    }
    async function yt(e, t, n, o, r, i, l, c, s, u, f, b, P) {
        var L = document.getElementById("server"),
            U = document.getElementById("proxyenabled");
        L.innerText = t, U.innerText = l ? "Enabled" : "Disabled";
        let k = Vt() ? gt(window.location.search) : {},
            C = k.renderer !== void 0 ? k.renderer === "webgpu" : jt();
        k.renderer !== void 0 && (i.applicationSettings.FFlagWasmPreferWebGPU = C ? "True" : "False"), console.info(`[WasmPlayer] Selected ${C?"WebGPU":"WebGL"}`), k.framePacing !== void 0 && (i.applicationSettings.FFlagWebClientRafFramePacing = k.framePacing !== "original" ? "True" : "False", i.applicationSettings.FFlagWebClientRafFramePacingAutoInterval = k.framePacing === "auto" ? "True" : "False", console.info(`[WasmPlayer] Frame pacing from URL: ${k.framePacing}`));
        let z = C ? await mt() : void 0;
        if (!C) {
            let x = e.getContext("webgl2", {
                powerPreference: "high-performance"
            }).getSupportedExtensions();
            console.log("Available WebGL Extensions:"), console.log(x), x.forEach(_ => console.log(`- ${_}`))
        }
        let se = {
                WebLogin: "2",
                RobloxLocaleId: r.robloxLocaleId,
                GameLocaleId: r.gameLocaleId
            },
            H = parseInt(i.applicationSettings.FIntWasmMemoryPages ?? "32768"),
            he = H * (64 * 1024);
        console.log(`Wasm Memory Bytes = ${he} Pages = ${H}`);
        let K = new WebAssembly.Memory({
                initial: H,
                maximum: H,
                shared: !0
            }),
            X = await Kt,
            A = performance.now();
        console.log(`[WASM-TIMING] createWebClient starting at ${A.toFixed(1)}ms from page load`);
        var a = {
            wasmMemory: K,
            preinitializedWebGPUDevice: z,
            hostInfo: X,
            locateFile: ie,
            mainScriptUrlOrBlob: ie("stub.js"),
            instantiateWasm: (m, x) => ((He ?? xt(pe.fileLocations["WebClient.wasm"])).then(M => WebAssembly.instantiate(M, m).then(Z => x(Z, M))).catch(M => {
                console.error("[wasm] instantiate failed", M), h.showFailure("Unable to start Roblox. Check the console and reload.")
            }), {}),
            audioProcessorUrl: ie("audio-processor-fast.js"),
            encoder: new TextEncoder,
            decoder: new TextDecoder,
            fontMap: {},
            onAbort: q,
            markEngineFaulted: q,
            preInit: [function() {
                let m = performance.now();
                window.__wasmPreInitTime = m, console.log(`[WASM-TIMING] preInit (before global ctors): +${(m-A).toFixed(1)}ms`)
            }],
            preRun: [function() {
                let m = performance.now();
                console.log(`[WASM-TIMING] preRun (before main): +${(m-A).toFixed(1)}ms`)
            }],
            onRuntimeInitialized: function() {
                let m = performance.now(),
                    x = window.__wasmPreInitTime ?? A;
                console.log(`[WASM-TIMING] onRuntimeInitialized: +${(m-A).toFixed(1)}ms total, ${(m-x).toFixed(1)}ms since preInit (includes global ctors)`), i.applicationSettings.FFlagWasmDeeplinkGameJoinTimingTelemetry?.toLowerCase() === "true" && (window.__webClientWasmCacheState = gn());
                let _ = a.cwrap("rbx_fs_add_file", "number", ["string", "array", "number"]),
                    M = a.cwrap("rbx_fs_load_index", "number", ["number", "number"]);
                a.cwrap("rbx_fs_set_base_url", null, ["string"])(B);
                let $ = a._malloc(s.length);
                if (!$) throw new Error(`Could not allocate ${s.length} bytes for WebClient.fsindex.txt`);
                a.HEAPU8.set(s, $);
                let ee = M($, s.length);
                if (a._free($), ee < 0) throw new Error("WebClient.fsindex.txt is malformed");
                console.log(`Indexed ${ee} assets`);
                let ve = window.__prefetchedAssets;
                if (ve) {
                    let y = a.cwrap("rbx_fs_preload_asset", "number", ["string", "number", "number"]);
                    for (let [T, I] of ve) {
                        let w = new Uint8Array(I),
                            g = a._malloc(w.length);
                        g && (a.HEAPU8.set(w, g), y(T, g, w.length) !== 0 && a._free(g))
                    }
                    console.log(`Preloaded ${ve.size} assets into VFS`), window.__prefetchedAssets = null
                }
                let le = (y, T) => {
                        let I = a.encoder.encode(T);
                        _(y, I, I.length)
                    },
                    ce = JSON.stringify(se);
                le("/appData/LocalStorage/appStorage.json", ce), le("/appData/LocalStorage/sitetest1.robloxlabs.com_appStorage.json", ce), le("/appData/LocalStorage/sitetest2.robloxlabs.com_appStorage.json", ce), le("/appData/LocalStorage/sitetest3.robloxlabs.com_appStorage.json", ce), a.set_roblox_base_url(`https://${t}/`), u !== null && (a.set_channel(u), console.log(`[WasmPlayer] Engine channel set to "${u||"production"}"`)), a.set_pretend_platform(Ne() ? "mobile" : "desktop"), i.applicationSettings.BaseUrl = "https://" + t, a.set_preloaded_flags(JSON.stringify(i)), nt(a), a.set_account_locales(r.robloxLocaleId, r.gameLocaleId), c && a.set_place_id(c), f !== void 0 && a.set_launch_params(f), b !== void 0 && a.set_launch_query(b), P !== void 0 && a.set_authenticated_user_id(P), a.set_browser_tracker_id(ln ?? "");
                let $e = window.robloxWasmHostConfig ?? window.__wasmHostConfig,
                    Ge = ($e ? $e.canStoreTelemetry : D.canStoreTelemetry) === !0;
                if (We() && a.set_can_store_telemetry(Ge), We() && Ge) {
                    let y = ct(zt());
                    a.set_session_tracking(y.sessionTrackingId, y.priorSessionExitsJson), window.addEventListener(ut, T => {
                        T.detail?.canStoreTelemetry === !1 && (lt(), a._web_client_revoke_telemetry_storage?.())
                    })
                } else(We() || Jt()) && Le();
                let Ee = document.getElementById("input-container"),
                    F = document.getElementById("input-textarea"),
                    G = document.getElementById("input-input");
                if (F && G) {
                    let y = a.cwrap("on_virtual_text_changed", null, ["number", "number", "number"]),
                        T = a.cwrap("on_return_pressed", null, []),
                        I = w => {
                            let g = w.target;
                            if (Fe() && g !== a.currentInput) return;
                            let v = g.value,
                                te = g.selectionStart ?? 0,
                                de = g.selectionEnd ?? 0,
                                ue = a.encoder.encode(v.substring(0, te)).length,
                                Se = te == de ? ue : a.encoder.encode(v.substring(0, de)).length;
                            if (a.pendingBytes = a.encoder.encode(v), Fe()) {
                                let Ve = g.selectionDirection === "backward";
                                y(a.pendingBytes.length, Ve ? Se : ue, Ve ? ue : Se)
                            } else y(a.pendingBytes.length, ue, Se)
                        };
                    if (F.addEventListener("input", I), F.addEventListener("click", I), G.addEventListener("input", I), G.addEventListener("click", I), G.addEventListener("keydown", w => {
                            w.key === "Enter" && (w.preventDefault(), T())
                        }), F.addEventListener("keydown", w => {
                            if (w.key !== "Enter") return;
                            !!a.currentInputMultiline || (w.preventDefault(), T())
                        }), Ee !== null && (a.inputContainer = Ee), a.textAreaElement = F, a.inputElement = G, Fe()) {
                        for (let g of [F, G]) g.addEventListener("selectionchange", I);
                        F.style.setProperty("overflow-y", "auto"), F.style.setProperty("scrollbar-width", "none");
                        let w = (g, v) => v.deltaY < 0 && g.scrollTop > 0 || v.deltaY > 0 && g.scrollTop + g.clientHeight < g.scrollHeight || v.deltaX < 0 && g.scrollLeft > 0 || v.deltaX > 0 && g.scrollLeft + g.clientWidth < g.scrollWidth;
                        Ee?.addEventListener("wheel", g => {
                            let v = g.target;
                            (v instanceof HTMLTextAreaElement || v instanceof HTMLInputElement) && w(v, g) || (g.preventDefault(), a.canvas.dispatchEvent(new WheelEvent(g.type, g)))
                        }, {
                            passive: !1
                        })
                    }
                } else console.error('Could not find element with id "input-textarea" or "input-input"');
                document.addEventListener("fullscreenchange", () => {
                    a.notify_fullscreen_change(!!document.fullscreenElement)
                });

                function je() {
                    let y = `(resolution: ${window.devicePixelRatio}dppx)`;
                    window.matchMedia(y).addEventListener("change", function() {
                        console.log("pixel ratio change observed"), a.update_pixel_ratio(a.getEffectiveDevicePixelRatio()), je()
                    }, {
                        once: !0
                    })
                }
                if (je(), "virtualKeyboard" in navigator) {
                    let y = navigator.virtualKeyboard,
                        T = a.cwrap("update_virtual_keyboard_bounds", null, ["number", "number", "number", "number"]);
                    y.overlaysContent = !0, y.addEventListener("geometrychange", I => {
                        let {
                            left: w,
                            bottom: g,
                            width: v,
                            height: te
                        } = I.target.boundingRect, de = g - te;
                        T(w, de, v, te)
                    })
                }
            },
            print: (...m) => {
                console.log(m.join(" "))
            },
            canvas: (e.addEventListener("webglcontextlost", m => {
                alert("WebGL context lost. You will need to reload the page."), m.preventDefault()
            }, !1), e),
            setStatus: m => {
                var M;
                if ((M = a.setStatus).last ?? (M.last = {
                        time: Date.now(),
                        text: ""
                    }), m !== a.setStatus.last.text) {
                    var x = m.match(/([^(]+)\((\d+(\.\d+)?)\/(\d+)\)/),
                        _ = Date.now();
                    if (!(x && _ - a.setStatus.last.time < 30))
                        if (a.setStatus.last.time = _, a.setStatus.last.text = m, x) {
                            let Z = x[1].trim(),
                                $ = Number(x[2]),
                                ee = Number(x[4]);
                            h.setStatus(ee > 0 ? `${Z} ${Math.round($/ee*100)}%` : Z)
                        } else m ? h.setStatus(m) : h.clearStatus()
                }
            },
            totalDependencies: 0,
            monitorRunDependencies: m => {
                a.totalDependencies = Math.max(a.totalDependencies, m), a.setStatus(m ? "Preparing... (" + (a.totalDependencies - m) + "/" + a.totalDependencies + ")" : "All downloads complete.")
            },
            logReadFiles: !0,
            saveIxpSettings: ot
        };
        let Y = ["pointerdown", "keydown", "touchstart"],
            Q = () => {
                for (let m of Y) window.removeEventListener(m, Q, !0);
                try {
                    a.resume_audio()
                } catch {}
            };
        for (let m of Y) window.addEventListener(m, Q, {
            capture: !0,
            passive: !0
        });
        let we = navigator.userAgentData?.mobile ?? /Mobi|Android/i.test(navigator.userAgent),
            d = parseFloat(new URLSearchParams(window.location.search).get("renderScale") || ""),
            p = Number.isFinite(d) && d > 0,
            O = p ? d : 1,
            R = p ? 1 / 0 : we ? 1.31 : 1 / 0;
        a.getEffectiveDevicePixelRatio = () => Math.min(window.devicePixelRatio || 1, R) * O, a.isMobileDevice = () => we;
        let N = !1;
        new ResizeObserver(() => {
            N = !0
        }).observe(e), a.applyPendingResize = () => {
            if (!N) return !1;
            N = !1;
            let m = a.getEffectiveDevicePixelRatio();
            return e.width = Math.round(e.clientWidth * m), e.height = Math.round(e.clientHeight * m), !0
        }, window.onerror = () => {
            h.showFailure("Roblox encountered a problem. Check the console and reload."), a.setStatus = m => {
                m && console.error("[post-exception status] " + m)
            }
        }, window.Module = a;
        let ye = await createWebClient(a),
            ae = performance.now();
        return console.log(`[WASM-TIMING] createWebClient resolved: +${(ae-A).toFixed(1)}ms total`), ye
    }
    window.__resolveGameExit = e => {
        console.log("[WasmPlayer] gameExit (no listener):", e)
    };
    var J = window;
    J.__downloadMicroProfile = (e, t, n) => {
        let o = new Blob([e], {
                type: n
            }),
            r = URL.createObjectURL(o),
            i = document.createElement("a");
        i.href = r, i.download = t, i.style.display = "none", document.body.appendChild(i), i.click(), i.remove(), setTimeout(() => URL.revokeObjectURL(r), 6e4)
    };
    J.startMicroProfile = () => {
        if (!window.Module?.start_microprofile_capture) {
            console.error("[MicroProfile] engine not ready");
            return
        }
        window.Module.start_microprofile_capture(), console.log("[MicroProfile] capture started")
    };
    J.stopMicroProfile = () => {
        if (!window.Module?.stop_microprofile_capture) {
            console.error("[MicroProfile] engine not ready");
            return
        }
        window.Module.stop_microprofile_capture(), console.log("[MicroProfile] capture stopped")
    };
    J.dumpMicroProfile = async (e = 5, t = 600) => {
        if (!window.Module?.dump_microprofile_html) {
            console.error("[MicroProfile] engine not ready");
            return
        }
        let n = !1;
        e > 0 && (window.Module.start_microprofile_capture(), n = !0, console.log(`[MicroProfile] capturing for ${e}s, then dumping...`), await new Promise(s => setTimeout(s, e * 1e3)));
        let o = performance.now(),
            r = window.Module.dump_microprofile_html(t),
            i = (performance.now() - o).toFixed(0);
        if (n && window.Module.stop_microprofile_capture(), !r || r.length === 0) {
            console.error("[MicroProfile] empty dump \u2014 capture may not have been active");
            return
        }
        console.log(`[MicroProfile] dumped ${(r.length/1024).toFixed(0)}KB in ${i}ms`), J.__lastMicroProfileHtml = r;
        let c = `MicroProfile_${new Date().toISOString().replace(/[:.]/g,"-")}.html`;
        J.__downloadMicroProfile?.(r, c, "text/html;charset=utf-8"), console.log(`[MicroProfile] triggered download: ${c}
[MicroProfile] desktop chrome://inspect alternative: copy(window.__lastMicroProfileHtml)`)
    };
    var fn = ["rbxPerfDeviceId.v1", "rbxDeviceProbe.v1", "rbxPerfSamples.v1"];

    function pn() {
        try {
            for (let e of fn) localStorage.removeItem(e)
        } catch {}
    }

    function hn(e) {
        console.error("[WasmPlayer] non-clean exit, keeping tab open:", e);
        let t = document.createElement("div");
        t.style.cssText = ["position:fixed", "inset:0", "z-index:1000", "background:rgba(0,0,0,0.85)", "color:#fff", "font-family:monospace", "font-size:14px", "display:flex", "flex-direction:column", "align-items:center", "justify-content:center", "padding:24px", "gap:12px", "text-align:center"].join(";");
        let n = document.createElement("div");
        n.textContent = e.reason === "crash" ? "Engine crashed" : `Exit: ${e.reason}`, n.style.cssText = "font-size:20px;font-weight:bold;color:#ff7070";
        let o = document.createElement("pre"),
            r = [e.errorType ? `type: ${e.errorType}` : null, e.errorMessage ? `message: ${e.errorMessage}` : null, e.statusCode !== void 0 ? `statusCode: ${e.statusCode}` : null].filter(Boolean);
        o.textContent = r.join(`
`) || "(no details)", o.style.cssText = "max-width:80vw;max-height:50vh;overflow:auto;white-space:pre-wrap;text-align:left;background:#111;padding:12px;border-radius:6px";
        let i = document.createElement("div");
        i.textContent = "Open devtools console for full logs. The tab is intentionally left open.", i.style.cssText = "opacity:0.75";
        let l = document.createElement("div");
        l.style.cssText = "display:flex;gap:8px";
        let c = document.createElement("button");
        c.textContent = "Reload", c.onclick = () => window.location.reload();
        let s = document.createElement("button");
        s.textContent = "Close tab", s.onclick = () => {
            window.close(), window.location.replace("about:blank")
        };
        for (let u of [c, s]) u.style.cssText = "padding:6px 14px;font:inherit;cursor:pointer";
        l.append(c, s), t.append(n, o, i, l), document.body.appendChild(t)
    }
    async function bn(e) {
        try {
            let t = await e.json();
            if (typeof t.id == "number" && Number.isSafeInteger(t.id) && t.id > 0) return t.id;
            console.warn("[Auth] /v1/users/authenticated response has no usable id")
        } catch (t) {
            console.warn("[Auth] Failed to read /v1/users/authenticated response:", t)
        }
    }
    async function wn(e) {
        let t = !1,
            n = new Promise(o => {
                window.__resolveGameExit = r => {
                    t || (t = !0, o(r))
                }
            });
        return await yt(e.canvas, e.robloxBaseUrl, e.websiteBaseUrl, e.authCookie, e.accountLocales, e.flags, e.enableProxy, e.placeId, e.assetIndex, e.channel, e.launchJson, e.launchQuery, e.authenticatedUserId), n
    }(async () => {
        let e = await tn();
        if (e.kind === "contended") {
            Qt();
            return
        }
        e.kind === "unavailable" ? console.warn("[WasmPlayer] Tab mutex unavailable; continuing without cross-tab coordination.") : console.log(`[WasmPlayer] Acquired tab mutex via ${e.mechanism}`);
        let t = performance.now(),
            n = 0;
        setInterval(() => {
            let d = performance.now(),
                p = (d - t).toFixed(1);
            t = d, console.log(`[MAIN] heartbeat #${++n} t=${d.toFixed(1)}ms delta=${p}ms`)
        }, 500), window.addEventListener("unhandledrejection", d => {
            let p = d.reason;
            if (console.error("[UNHANDLED-REJECTION]", p), p && p.stack && console.error("[UNHANDLED-REJECTION stack]", p.stack), p && typeof p == "object")
                for (let O of Object.getOwnPropertyNames(p)) console.error("  ." + O + " =", p[O]);
            window.Module?._web_client_record_browser_event?.(Pe.unhandledRejection)
        }), window.addEventListener("error", d => {
            console.error("[WINDOW-ERROR]", d.message, d.filename + ":" + d.lineno + ":" + d.colno), d.error && d.error.stack && console.error("[WINDOW-ERROR stack]", d.error.stack), window.Module?._web_client_record_browser_event?.(Pe.jsError)
        }), pn();
        let o = new URLSearchParams(window.location.search),
            r = window.location.hostname,
            i = r == "roblox.com" || r.endsWith(".roblox.com") || r.endsWith(".robloxlabs.com"),
            l = W[ht].websiteHost,
            c = S?.baseUrl ?? l,
            s = o.has("placeId") ? Number(o.get("placeId")) : void 0,
            u = s !== void 0 && Number.isSafeInteger(s) && s > 0 ? s : void 0,
            f = D.channel,
            b = Qe(ht, f).then(d => (S && Object.assign(d.applicationSettings, S.getFlagOverrides()), Ne() || (d.applicationSettings.FFlagHideCursorForNonMouseUsers = "False"), et(d), d)),
            P;
        if (i && !u && (o.has("userId") && (await b, pt() && (P = Me(window.location.search, u))), P?.userId === void 0)) {
            window.location.replace(`https://${l}`);
            return
        }
        let L = i ? void 0 : S?.apiProxy;
        h.prepare(u), h.setStatus(u ? "Preparing experience\u2026" : "Preparing Roblox\u2026"), u && h.loadExperience(u, {
            robloxBaseUrl: c,
            proxy: L
        }), window.__onDefaultLoadingScreenRemoved = () => h.dismissAfterRenderedFrame();
        var U = document.getElementById("canvas");
        console.log(window.devicePixelRatio), He = xt(pe.fileLocations["WebClient.wasm"]), He.catch(d => {
            console.error("[wasm] engine load failed", d), h.showFailure("Failed to load Roblox. Please reload the page.")
        }), await (d => new Promise((p, O) => {
            let R = document.createElement("script");
            R.crossOrigin = "anonymous", R.src = d, R.onload = () => p(R), R.onerror = () => O(new Error(`Script load error for ${d}`)), document.head.appendChild(R)
        }))(ie("WebClient.js"));
        let C = "",
            z;
        if (i) try {
            let d = await fetch(`https://${l.replace(/^www\./,"users.")}/v1/users/authenticated`, {
                credentials: "include"
            });
            if (!d.ok) {
                console.log("[Auth] No active session, redirecting to login"), window.location.href = `https://${l}/login`;
                return
            }
            z = d
        } catch (d) {
            console.warn("[Auth] Auth check failed, proceeding anyway:", d)
        } else if (S) {
            if (S.authCookie == "" || S.isCookieFromPool()) {
                let p = await S.allocateCookieFromPool();
                if (!p && S.isCookieFromPool() && (console.log("[CookiePool] Lease expired, retrying allocation..."), S.setAuthCookie(""), p = await S.allocateCookieFromPool()), p) console.log(`[CookiePool] Lease active: ${p.username}`), S.setAuthCookie(p.cookie);
                else if (S.authCookie == "") {
                    console.log("[CookiePool] No cookie available, redirecting to settings"), window.location.href = window.location.href.replace("WebClient.html", "WasmSettings.html");
                    return
                }
            } else console.log("[CookiePool] Using user-supplied cookie (skipping pool)");
            C = S.authCookie
        } let se = L !== void 0,
            H = window.location.origin;
        (window.location + "").replace("/WebClient/WebClient.html", "");
        let he = rn(c, L),
            [K, X, A] = await Promise.all([b, fetch(ie("WebClient.fsindex.txt")).then(async d => {
                if (!d.ok) throw new Error(`WebClient.fsindex.txt: HTTP ${d.status}`);
                return new Uint8Array(await d.arrayBuffer())
            }), he]),
            a;
        z && qt() && (a = await bn(z));
        let Y, Q, be = u !== void 0;
        if (pt() && (P ?? (P = Me(window.location.search, u)), Y = P.launchJson, Q = window.location.search, P.userId !== void 0 && (be = !0)), K.applicationSettings.FFlagWasmPrefetchAllAssets === "true") {
            let d = ft(X),
                p = window.__prefetchedAssets = new Map;
            await new Promise(R => {
                let N = 0,
                    xe = 0,
                    ye = 0,
                    ae = () => {
                        for (; N < 20 && xe < d.length;) {
                            N++;
                            let m = d[xe++],
                                x = `${B}${m.path}`;
                            fetch(x).then(_ => _.ok ? _.arrayBuffer() : null).then(_ => {
                                _ && p.set(m.path, _)
                            }).finally(() => {
                                N--, ++ye === d.length ? R() : ae()
                            })
                        }
                    };
                ae()
            }), console.log(`Prefetch completed: ${d.length} assets`)
        } else console.log("No prefetch: assets will be fetched on-demand");
        if (be) {
            let d = await wn({
                canvas: U,
                robloxBaseUrl: c,
                websiteBaseUrl: H,
                authCookie: C,
                accountLocales: A,
                flags: K,
                enableProxy: se,
                placeId: u,
                launchJson: Y,
                launchQuery: Q,
                assetIndex: X,
                channel: f,
                authenticatedUserId: a
            });
            window.opener && window.opener.postMessage({
                type: "gameExit",
                ...d
            }, "*"), d.reason === "leave" || d.reason === "native_exit" ? (dt(), h.dismiss(), setTimeout(() => {
                window.close(), window.location.replace("about:blank")
            }, 50)) : d.reason !== "join_failed" && hn(d)
        } else await yt(U, c, H, C, A, K, se, u, X, f), h.dismiss()
    })().catch(e => {
        e instanceof WebAssembly.RuntimeError && q(), console.error("[WasmPlayer] startup failed:", e), h.showFailure("Unable to start Roblox. Check the console and reload.")
    });
})();

;
! function() {
    try {
        var g = globalThis,
            s = new g.Error().stack;
        s && ((g._sentryDebugIds = g._sentryDebugIds || {})[s] = "b724c95c-294f-55ac-8724-d7781f4f9435")
    } catch (e) {}
}();
//# debugId=b724c95c-294f-55ac-8724-d7781f4f9435