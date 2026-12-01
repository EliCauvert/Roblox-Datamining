"use strict";
(() => {
    var ye = {
            jsError: 0,
            unhandledRejection: 1
        },
        D = {
            unknown: 0,
            hit: 1,
            miss: 2
        };
    var T = {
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

    function Ne(e) {
        return typeof e == "string" && Object.prototype.hasOwnProperty.call(T, e)
    }

    function Be(e) {
        let t = e.trim().toLowerCase();
        return t === "" || t === "live" || t === "production"
    }
    var ht = {
            0: "",
            1: "Windows",
            2: "macOS",
            3: "iOS",
            4: "Android",
            5: "Linux",
            6: "Chrome OS"
        },
        bt = {
            Chrome: "Google Chrome",
            Chromium: "Chromium",
            Edg: "Microsoft Edge",
            Opera: "Opera",
            SamsungInternet: "Samsung Internet"
        };

    function te(e) {
        return (e ?? "").replace(/[^A-Za-z0-9 ._-]/g, "").trim()
    }

    function $(e, t) {
        return e.match(t)?.[1] ?? ""
    }
    async function wt(e) {
        if (!e?.getHighEntropyValues) return {};
        let t;
        try {
            let n = new Promise(o => {
                    t = setTimeout(() => o({}), 500)
                }),
                r = e.getHighEntropyValues(["model", "platformVersion", "fullVersionList"]);
            return await Promise.race([r, n])
        } catch (n) {
            return console.warn("[host-info] Client Hints unavailable", n), {}
        } finally {
            clearTimeout(t)
        }
    }

    function De(e, t, n, r) {
        return /Android/i.test(t) || /Android/i.test(e) ? 4 : /iPhone|iPad|iPod/i.test(t) || /iPhone|iPad|iPod/i.test(e) || n === "MacIntel" && r > 1 ? 3 : /Windows/i.test(t) || /Windows NT/i.test(e) ? 1 : /Chrome OS|CrOS/i.test(t) || /CrOS/i.test(e) ? 6 : /Mac/i.test(t) || /Mac OS X/i.test(e) ? 2 : /Linux/i.test(t) || /Linux/i.test(e) ? 5 : 0
    }

    function $e() {
        let e = navigator,
            t = e.platform || "",
            n = e.userAgentData?.platform || t;
        return De(e.userAgent || "", n, t, e.maxTouchPoints || 0)
    }

    function xt(e, t) {
        switch (t) {
            case 4:
                return $(e, /Android ([\d.]+)/);
            case 3:
                return $(e, /OS ([\d_]+) like Mac OS X/).replace(/_/g, ".");
            case 1:
                return $(e, /Windows NT ([\d.]+)/);
            case 6:
                return $(e, /CrOS \S+ ([\d.]+)/);
            case 2:
                return $(e, /Mac OS X ([\d_.]+)/).replace(/_/g, ".");
            case 5:
            case 0:
                return ""
        }
    }

    function yt(e) {
        let t = $(e, /Android [^;)]*;\s*([^;)]+?)(?: Build\/[^;)]*)?\)/);
        return t === "K" ? "" : t
    }

    function vt(e, t) {
        let n;
        return (n = e.match(/SamsungBrowser\/([\d.]+)/)) ? ["SamsungInternet", n[1]] : (n = e.match(/(?:OPR|Opera|OPX)\/([\d.]+)/)) ? ["Opera", n[1]] : (n = e.match(/Edg(?:A|iOS)?\/([\d.]+)/)) ? ["Edg", n[1]] : (n = e.match(/(?:Firefox|FxiOS)\/([\d.]+)/)) ? ["Firefox", n[1]] : (n = e.match(/Chromium\/([\d.]+)/)) ? ["Chromium", n[1]] : (n = e.match(/(?:Chrome|CriOS)\/([\d.]+)/)) ? [t.includes("Chromium") && !t.includes("Google Chrome") ? "Chromium" : "Chrome", n[1]] : (n = e.match(/Version\/([\d.]+).*Safari/)) ? ["Safari", n[1]] : ["", ""]
    }
    var Et = {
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
    async function St(e) {
        let t = e.userAgent || "",
            n = e.userAgentData,
            r = e.platform || "",
            o = await wt(n),
            i = o.platform || n?.platform || r,
            d = De(t, i, r, e.maxTouchPoints || 0),
            l = d !== 0 && o.platformVersion || xt(t, d),
            a = o.model || (d === 4 ? yt(t) : ""),
            [u, g] = vt(t, (n?.brands ?? []).map(A => A.brand)),
            h = bt[u],
            E = o.fullVersionList?.find(A => A.brand === h)?.version,
            S = window.devicePixelRatio || 0,
            k = screen.width || 0,
            W = screen.height || 0;
        return {
            hostOS: d,
            osName: ht[d],
            osVersion: te(l),
            deviceModel: te(a),
            browserName: u,
            browserVersion: te(E || g),
            mobile: o.mobile ?? n?.mobile ?? /Mobi/i.test(t),
            screenWidthDip: k,
            screenHeightDip: W,
            screenWidthPx: Math.round(k * S),
            screenHeightPx: Math.round(W * S),
            dpi: Math.round(96 * S)
        }
    }
    var Ge = {
        gpuVendor: "",
        gpuRenderer: ""
    };

    function _t() {
        let e = document.createElement("canvas").getContext("webgl2");
        if (!e) return Ge;
        try {
            let t = e.getExtension("WEBGL_debug_renderer_info"),
                n = e.getParameter(t ? t.UNMASKED_VENDOR_WEBGL : e.VENDOR),
                r = e.getParameter(t ? t.UNMASKED_RENDERER_WEBGL : e.RENDERER);
            return {
                gpuVendor: te(String(n ?? "")),
                gpuRenderer: te(String(r ?? ""))
            }
        } finally {
            e.getExtension("WEBGL_lose_context")?.loseContext()
        }
    }
    async function je() {
        let e = navigator,
            t = Et;
        try {
            t = await St(e)
        } catch (r) {
            console.warn("[host-info] parsing failed; reporting empty values", r)
        }
        let n = Ge;
        try {
            n = _t()
        } catch (r) {
            console.warn("[host-info] GPU query failed; reporting empty values", r)
        }
        return {
            ...t,
            ...n,
            memoryMB: Math.round((e.deviceMemory || 0) * 1024),
            cpuLogicalCount: e.hardwareConcurrency || 0
        }
    }
    var Pt = "WebClientApp",
        Ct = {
            4: "AndroidWebClientApp",
            3: "iOSWebClientApp",
            1: "WindowsWebClientApp",
            2: "MacWebClientApp"
        };
    async function Ve(e, t) {
        let n = {
            applicationSettings: {}
        };
        e in T || console.error(`[ClientSettings] Unknown server environment "${e}" \u2014 defaulting to production flags`);
        let r = e in T ? T[e] : T.prod,
            o = Ct[$e()] ?? Pt,
            i = `/v2/settings/application/${o}`,
            d = t !== null && !Be(t) ? `${i}/bucket/${encodeURIComponent(t)}` : i,
            l = `https://${r.settingsFlagsHost}${d}`,
            a = `${r.settingsFlagsHost} (${o}, ${e}, ${t||"production"})`;
        try {
            let u = await fetch(l);
            if (u.ok) {
                let g = await u.json();
                if (g?.applicationSettings) return console.log(`[Flags] Fetched ${Object.keys(g.applicationSettings).length} preloaded flag(s) from ${a}`), g;
                console.warn(`[Flags] ${a} returned no applicationSettings; using engine defaults`)
            } else console.warn(`[Flags] ${a} HTTP ${u.status}; using engine defaults`)
        } catch (u) {
            console.warn(`[Flags] ${a} fetch failed; using engine defaults:`, u)
        }
        return n
    }
    var It = ["_PlaceFilter", "_UniverseFilter", "_DataCenterFilter"],
        de = null,
        qe = new Set;

    function Je(e) {
        de = {
            ...e.applicationSettings
        }
    }

    function Lt(e) {
        if (de === null) throw new Error(`[FastFlags] ${e} read before initFastFlags`);
        if (!qe.has(e)) {
            qe.add(e);
            for (let t of It)`${e}${t}` in de && console.warn(`[FastFlags] ${e}${t} is ignored by the frontend; ${e} uses only its unfiltered value`)
        }
        return de[e]
    }

    function M(e) {
        let t = `FFlag${e}`;
        return () => {
            let n = Lt(t);
            return n === "true" || n === "True"
        }
    }
    var ze = "rbxIxpSettings.v1";

    function Ke(e) {
        let t = null;
        try {
            t = localStorage.getItem(ze)
        } catch (n) {
            console.warn("[IXP] Could not read the IXP cache:", n)
        }
        t && (e.set_cached_ixp_settings(t), console.log(`[IXP] Loaded cached IXP settings (${t.length} bytes)`))
    }

    function Xe(e) {
        try {
            localStorage.setItem(ze, e)
        } catch (t) {
            console.warn("[IXP] Could not write the IXP cache:", t)
        }
    }
    var ue = "rbx.sessionExit.";

    function kt(e) {
        return e === "tabClose" || e === "menuExit"
    }
    var Qe = "tabClose",
        Ze = !1,
        et = !1;

    function Ye(e) {
        return e instanceof WebAssembly.RuntimeError || e instanceof ErrorEvent
    }

    function G() {
        Ze = !0
    }

    function At() {
        return typeof crypto < "u" && typeof crypto.randomUUID == "function" ? crypto.randomUUID() : `${Date.now().toString(36)}-${Math.random().toString(36).slice(2,12)}`
    }

    function tt(e) {
        let t = [];
        for (let n = 0; n < e.length; n++) {
            let r = e.key(n);
            r?.startsWith(ue) && t.push(r)
        }
        return t
    }

    function Rt(e) {
        let t = {},
            n = Date.now();
        for (let r of tt(e)) {
            let o = null;
            try {
                o = JSON.parse(e.getItem(r) ?? "null")
            } catch {
                o = null
            }
            if (!o || !kt(o.reason) || typeof o.t != "number" || n - o.t > 2592e6) {
                e.removeItem(r);
                continue
            }
            t[r.slice(ue.length)] = o.reason
        }
        return t
    }

    function ve() {
        try {
            let e = window.localStorage;
            for (let t of tt(e)) e.removeItem(t)
        } catch (e) {
            console.warn("[session-exit-marker] failed to clear session exit markers:", e)
        }
    }

    function nt() {
        et = !0, ve()
    }

    function ot() {
        let e = At(),
            t = ue + e,
            n;
        try {
            n = window.localStorage
        } catch (o) {
            return console.warn("[session-exit-marker] localStorage unavailable; tab closes will be inferred as crashes:", o), {
                sessionTrackingId: e,
                priorSessionExitsJson: "{}"
            }
        }
        let r = {};
        try {
            r = Rt(n)
        } catch (o) {
            console.warn("[session-exit-marker] failed to read prior session markers:", o)
        }
        return window.__clearSessionExitMarker = o => {
            try {
                n.removeItem(ue + o)
            } catch {}
        }, window.addEventListener("error", o => {
            Ye(o.error) && G()
        }), window.addEventListener("unhandledrejection", o => {
            Ye(o.reason) && G()
        }), window.addEventListener("pagehide", () => {
            if (!(Ze || et)) try {
                n.setItem(t, JSON.stringify({
                    reason: Qe,
                    t: Date.now()
                }))
            } catch (o) {
                console.warn("[session-exit-marker] failed to write exit marker:", o)
            }
        }), window.addEventListener("pageshow", o => {
            if (o.persisted) try {
                n.removeItem(t)
            } catch {}
        }), {
            sessionTrackingId: e,
            priorSessionExitsJson: JSON.stringify(r)
        }
    }

    function rt() {
        Qe = "menuExit"
    }
    var it = "wasmhostconfigchange";
    var Tt = M("RenderWebGpuTextureCompressionUnaligned");
    async function st() {
        console.info("[WebGPU] Requesting high-performance adapter");
        let e = navigator.gpu;
        if (!e) throw new Error("WebGPU is unavailable in this browser.");
        let t = await e.requestAdapter({
            powerPreference: "high-performance"
        });
        if (!t) throw new Error("The browser did not provide a WebGPU adapter.");
        if (console.info("[WebGPU] Adapter features:", [...t.features].sort().join(", ")), !t.features.has("texture-compression-bc") && !t.features.has("texture-compression-etc2")) throw new Error("WebGPU requires BC or ETC2 texture compression.");
        let n = ["texture-compression-bc", "texture-compression-bc-sliced-3d", "texture-compression-etc2", "texture-compression-astc", "texture-formats-tier1", "rg11b10ufloat-renderable", "float32-filterable", "timestamp-query"];
        Tt() && n.push("texture-compression-unaligned");
        let r = n.filter(i => t.features.has(i) && (i !== "texture-compression-bc-sliced-3d" || t.features.has("texture-compression-bc")));
        console.info("[WebGPU] Feature query:", n.map(i => `${i}=${t.features.has(i)}`).join(", ")), console.info("[WebGPU] Requesting device features:", r.join(", "));
        let o = await t.requestDevice({
            requiredFeatures: r
        });
        return console.info("[WebGPU] Device initialized with features:", [...o.features].sort().join(", ")), o
    }

    function at(e) {
        let t = new URLSearchParams(e),
            n = {},
            r = t.get("renderer")?.toLowerCase();
        return r === "webgl" || r === "webgpu" ? n.renderer = r : r !== void 0 && console.warn(`[RenderQueryParams] Ignoring renderer="${r}"; expected webgl or webgpu`), n
    }
    var Ee = [250, 500, 1e3, 2e3],
        Mt = 600,
        ne = new URLSearchParams(window.location.search).get("errorPromptModal") !== "0",
        Se = 1;

    function _e(e, t, n) {
        let r = new URL(e.includes("://") ? e : `https://${e}`),
            o = r.hostname.split(".");
        return o[0] === "www" ? o[0] = t : o.unshift(t), r.hostname = o.join("."), r.pathname = n, r.search = "", r.hash = "", r.href
    }

    function Wt(e, t) {
        return new Promise((n, r) => {
            let o = window.setTimeout(n, e);
            t.addEventListener("abort", () => {
                window.clearTimeout(o), r(new DOMException("Loading screen request cancelled", "AbortError"))
            }, {
                once: !0
            })
        })
    }
    var me = class {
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
            let r = t.trim();
            !r || !this.status || n < this.statusPriority || (this.statusPriority = n, this.status.textContent = r, this.status.removeAttribute("aria-valuenow"), this.status.removeAttribute("title"))
        }
        clearStatus() {
            this.clearStatusWithPriority(0)
        }
        clearStatusWithPriority(t) {
            !this.status || t < this.statusPriority || this.statusPriority === 2 || (this.statusPriority = 0, this.status.textContent = "", this.status.removeAttribute("aria-valuenow"))
        }
        setDownloadProgress(t, n) {
            let r = o => (o / 1048576).toFixed(1);
            this.setStatus(n > 0 ? `Downloading Roblox\u2026 ${r(t)} / ${r(n)} MB (${Math.round(t/n*100)}%)` : `Downloading Roblox\u2026 ${r(t)} MB`), this.status && this.statusPriority === 0 && n > 0 && this.status.setAttribute("aria-valuenow", String(Math.round(t / n * 100)))
        }
        showFailure(t) {
            this.showFailureDetails(t, null, "browser", Se)
        }
        showEngineFailure(t) {
            let n = t.source === "gui-service" ? 3 : 2;
            this.showFailureDetails(t.message || "Unable to join the experience.", t.errorCode, t.source, n, t.statusCode)
        }
        loadExperience(t, n) {
            return this.loadPromise ? this.loadPromise : (this.loadPromise = this.loadExperienceData(t, n).catch(r => {
                r instanceof DOMException && r.name === "AbortError" || console.warn("[LoadingScreen] Experience presentation data unavailable:", r)
            }), this.loadPromise)
        }
        dismiss() {
            this.dismissed || this.hasEngineFailure() || (this.dismissed = !0, this.abortController.abort(), this.cancelPendingDismissal(), this.root?.setAttribute("aria-busy", "false"), this.root?.classList.add("loading-exiting"), this.dismissTimeout = window.setTimeout(() => {
                this.dismissTimeout = null, this.hiddenAfterSuccess = !0, this.setRootHidden(!0)
            }, Mt))
        }
        dismissAfterRenderedFrame() {
            this.experienceLoaded = !0, !(this.dismissed || this.dismissAnimationFrame !== null || this.hasEngineFailure()) && (this.dismissAnimationFrame = window.requestAnimationFrame(() => {
                this.dismissAnimationFrame = window.requestAnimationFrame(() => {
                    this.dismissAnimationFrame = null, this.dismiss()
                })
            }))
        }
        showFailureDetails(t, n, r, o, i = null) {
            if (this.hiddenAfterSuccess || o < this.failureSourcePriority || this.experienceLoaded && o <= Se) return;
            this.failureSourcePriority = o, this.statusPriority = 2, this.dismissed = !1, this.cancelPendingDismissal();
            let d = n !== null && Number.isInteger(n) && n > 0,
                l = t.trim() || "Unable to join the experience.",
                a = d ? `${l}
Error Code: ${n}` : l;
            this.status && (this.status.textContent = a, this.status.removeAttribute("aria-valuenow"), this.status.title = [`Source: ${r}`, ...i !== null ? [`Join status: ${i}`] : []].join("; ")), ne && this.errorTitle && (this.errorTitle.textContent = r === "teleport" ? "Teleport Failed" : r === "browser" ? "Error" : "Join Error"), ne && this.errorMessage && (this.errorMessage.textContent = l), ne && this.errorCode && (this.errorCode.textContent = r === "browser" ? "" : `(Error Code: ${d?n:-1})`), this.errorPanel && (this.errorPanel.hidden = !ne), this.root && (this.setRootHidden(!1), this.root.classList.remove("loading-exiting"), this.root.classList.toggle("loading-failed", ne), this.root.setAttribute("aria-label", "Unable to join Roblox"), this.root.setAttribute("aria-busy", "false"))
        }
        hasEngineFailure() {
            return this.failureSourcePriority > Se
        }
        setRootHidden(t) {
            this.root && (this.root.hidden = t, this.root.style.display = t ? "none" : "")
        }
        cancelPendingDismissal() {
            this.dismissAnimationFrame !== null && (window.cancelAnimationFrame(this.dismissAnimationFrame), this.dismissAnimationFrame = null), this.dismissTimeout !== null && (window.clearTimeout(this.dismissTimeout), this.dismissTimeout = null)
        }
        async loadExperienceData(t, n) {
            let r = _e(n.robloxBaseUrl, "economy", `/v2/assets/${t}/details`),
                o = _e(n.robloxBaseUrl, "apis", `/universes/v1/places/${t}/universe`),
                i = this.fetchJson(r, n).then(l => this.applyProductInfo(l)),
                d = this.fetchJson(o, n).then(async l => {
                    if (typeof l.universeId != "number" || l.universeId <= 0) return;
                    let a = _e(n.robloxBaseUrl, "thumbnails", "/"),
                        u = new URL("/v1/games/icons", a);
                    u.search = new URLSearchParams({
                        universeIds: String(l.universeId),
                        returnPolicy: "PlaceHolder",
                        size: "256x256",
                        format: "Png",
                        isCircular: "false"
                    }).toString();
                    let g = new URL("/v1/games/multiget/thumbnails", a);
                    g.search = new URLSearchParams({
                        universeIds: String(l.universeId),
                        countPerUniverse: "1",
                        defaults: "true",
                        size: "768x432",
                        format: "Png",
                        isCircular: "false"
                    }).toString(), await Promise.all([this.reportPresentationFailure("experience icon", this.fetchThumbnailUrl(u.href, n, h => h.data?.[0]).then(h => this.applyImage(this.icon, this.iconShell, h))), this.reportPresentationFailure("experience background", this.fetchThumbnailUrl(g.href, n, h => h.data?.[0]?.thumbnails?.[0]).then(h => this.applyImage(this.background, this.background?.parentElement ?? null, h)))])
                });
            await Promise.all([this.reportPresentationFailure("experience details", i), this.reportPresentationFailure("experience artwork", d)])
        }
        async fetchJson(t, n) {
            let r = n.proxy ? n.proxy.url(t) : t,
                o = await fetch(r, {
                    credentials: "include",
                    signal: this.abortController.signal,
                    ...n.proxy ? {
                        headers: n.proxy.authHeaders()
                    } : {}
                });
            if (!o.ok) throw new Error(`${new URL(t).hostname} returned HTTP ${o.status}`);
            return o.json()
        }
        async fetchThumbnailUrl(t, n, r) {
            for (let o = 0; o <= Ee.length; ++o) {
                let i = r(await this.fetchJson(t, n));
                if (i?.state === "Completed" && typeof i.imageUrl == "string") return i.imageUrl;
                if (i?.state !== "Pending" || o === Ee.length) throw new Error(`${new URL(t).pathname} returned thumbnail state ${String(i?.state)}`);
                await Wt(Ee[o], this.abortController.signal)
            }
            return null
        }
        applyProductInfo(t) {
            this.title && typeof t.Name == "string" && t.Name && (this.title.textContent = t.Name);
            let n = t.Creator?.Name;
            this.creator && typeof n == "string" && n && (this.creator.textContent = n, this.creator.hidden = !1), this.verifiedBadge && t.Creator?.HasVerifiedBadge === !0 && (this.verifiedBadge.hidden = !1)
        }
        applyImage(t, n, r) {
            !t || !n || !r || (t.addEventListener("load", () => {
                n.classList.add("loading-image-ready")
            }, {
                once: !0
            }), t.addEventListener("error", () => {
                console.warn(`[LoadingScreen] Browser rejected image ${r}`), t.removeAttribute("src")
            }, {
                once: !0
            }), t.src = r)
        }
        async reportPresentationFailure(t, n) {
            try {
                await n
            } catch (r) {
                if (r instanceof DOMException && r.name === "AbortError") throw r;
                console.warn(`[LoadingScreen] Failed to load ${t}:`, r)
            }
        }
    };
    var Pe = `rbxfsindex 1
`;

    function lt(e) {
        let t = new TextDecoder;
        if (t.decode(e.subarray(0, Pe.length)) !== Pe) throw new Error("WebClient.fsindex.txt: unsupported header");
        let n = [],
            r = new Uint8Array(0),
            o = Pe.length,
            i = l => {
                let a = e.indexOf(l, o);
                if (a < 0) throw new Error("WebClient.fsindex.txt: truncated line");
                let u = e.subarray(o, a);
                return o = a + 1, u
            },
            d = l => {
                let a = t.decode(l);
                if (!/^[0-9]+$/.test(a)) throw new Error("WebClient.fsindex.txt: malformed line");
                return Number(a)
            };
        for (; o < e.length;) {
            let l = d(i(9)),
                a = i(9);
            if (a.includes(10)) throw new Error("WebClient.fsindex.txt: malformed line");
            let u = d(i(10));
            if (l > r.length) throw new Error("WebClient.fsindex.txt: malformed line");
            let g = new Uint8Array(l + a.length);
            g.set(r.subarray(0, l)), g.set(a, l), n.push({
                path: t.decode(g),
                size: u
            }), r = g
        }
        return n
    }

    function Ft(e, t) {
        if (t === null) return;
        let n = Number(t);
        if (Number.isSafeInteger(n) && n > 0) return n;
        console.warn(`[LaunchParams] Ignoring ${e}="${t}"; expected a positive integer`)
    }

    function Ce(e, t) {
        let n = new URLSearchParams(e),
            r = a => n.get(a) || void 0,
            o = Ft("userId", n.get("userId"));
        if (t === void 0 && o === void 0) return {};
        let i = {
                userId: o?.toString(),
                launchData: r("launchData")
            },
            d = {
                gameInstanceId: r("gameInstanceId"),
                accessCode: r("accessCode"),
                linkCode: r("linkCode") ?? r("privateServerLinkCode")
            };
        t !== void 0 ? Object.assign(i, d) : Object.values(d).some(a => a !== void 0) && console.warn("[LaunchParams] Ignoring server parameters without a placeId; following userId");
        let l = {};
        for (let [a, u] of Object.entries(i)) u !== void 0 && (l[a] = u);
        return Object.keys(l).length === 0 ? {
            userId: o
        } : (t !== void 0 && (l.placeId = t.toString()), {
            userId: o,
            launchJson: JSON.stringify(l)
        })
    }
    Error.stackTraceLimit = 1 / 0;
    var Ut = M("WasmPreferWebGPU"),
        Ot = M("WebClientRenderQueryParams"),
        ct = M("WebClientDeepLinkLaunchParams"),
        Ht = M("WebClientStartRealtimeOnStartup"),
        Ie = M("WebSessionTrackingPersistence2"),
        Nt = M("WebPurgeSessionTrackingWhenDisabled"),
        Bt = je(),
        f = new me;
    window.__onEngineLoadingStatus = e => {
        e.kind === "failure" ? (console.error("[LoadingScreen] Engine failure:", e), f.showEngineFailure(e)) : e.message.trim() ? f.setEngineStatus(e.message) : f.clearEngineStatus()
    };

    function Re() {
        return navigator.userAgent.includes("Android")
    }
    if (!Re()) document.querySelector("#canvas").classList.add("fullscreencanvas");
    else {
        let e = document.createElement("meta");
        e.name = "viewport", e.content = "width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0", document.getElementsByTagName("head")[0].appendChild(e), document.querySelector("#canvas").classList.add("mobilecanvas")
    }
    var N = (() => {
            let e = window.__wasmLoaderContext;
            if (!e) throw new Error("window.__wasmLoaderContext is missing; WasmPlayer.js must be loaded by WasmLoader.js");
            return e
        })(),
        H = N.engineBase,
        dt = Ne(N.server) ? N.server : "prod",
        w = window.__wasmDevSettings,
        Te = window.location.origin,
        Dt = "roblox-webclient-active",
        oe = "roblox-webclient-active-tab-v1";

    function $t() {
        return typeof crypto.randomUUID == "function" ? crypto.randomUUID() : `${Date.now().toString(36)}-${Math.random().toString(36).slice(2)}`
    }

    function Le(e) {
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

    function Gt() {
        let e = document.getElementById("loading-overlay");
        e?.classList.add("tab-lock-contended"), e?.setAttribute("aria-busy", "false"), document.getElementById("canvas")?.classList.add("tab-lock-contended");
        let t = document.getElementById("status");
        t && (t.textContent = "Roblox is already running in another tab. Close that tab, then reload this one.")
    }
    async function jt() {
        return "locks" in navigator ? new Promise(e => {
            let t = !1,
                n = r => {
                    t || (t = !0, e(r))
                };
            navigator.locks.request(Dt, {
                ifAvailable: !0
            }, r => {
                if (r === null) {
                    n("contended");
                    return
                }
                let o, i = new Promise(d => {
                    o = d
                });
                return n({
                    release: o
                }), i
            }).catch(r => {
                console.warn("[WasmPlayer] navigator.locks failed; trying localStorage lease:", r), n(null)
            })
        }) : null
    }

    function Vt() {
        let e;
        try {
            if (e = window.localStorage, Le(e.getItem(oe)) !== null) return {
                kind: "contended"
            }
        } catch (o) {
            return console.warn("[WasmPlayer] localStorage is unavailable for tab coordination:", o), {
                kind: "unavailable"
            }
        }
        let t = $t(),
            n = !1,
            r = () => {
                if (!n) {
                    n = !0;
                    try {
                        Le(e.getItem(oe))?.ownerId === t && e.removeItem(oe)
                    } catch (o) {
                        console.warn("[WasmPlayer] Failed to release localStorage tab lock:", o)
                    }
                }
            };
        try {
            if (e.setItem(oe, JSON.stringify({
                    ownerId: t
                })), Le(e.getItem(oe))?.ownerId !== t) return {
                kind: "contended"
            }
        } catch (o) {
            return console.warn("[WasmPlayer] Failed to acquire localStorage tab lock:", o), {
                kind: "unavailable"
            }
        }
        return window.addEventListener("pagehide", r, {
            once: !0
        }), {
            kind: "acquired",
            lease: {
                release: r
            },
            mechanism: "local-storage"
        }
    }
    async function qt() {
        let e = await jt();
        return e === "contended" ? {
            kind: "contended"
        } : e !== null ? {
            kind: "acquired",
            lease: e,
            mechanism: "navigator-locks"
        } : Vt()
    }
    var Jt = "/v1/locales/user-localization-locus-supported-locales";

    function zt(e) {
        let t = new URL(e.includes("://") ? e : `https://${e}`),
            n = t.hostname.split(".");
        return n[0] === "www" ? n[0] = "locale" : n[0] !== "locale" && n.unshift("locale"), t.hostname = n.join("."), t.pathname = Jt, t.search = "", t.hash = "", t.href
    }

    function ut(e) {
        if (typeof e != "object" || e === null) return "";
        let t = e.locale;
        return typeof t == "string" ? t.trim() : ""
    }
    async function Kt(e, t) {
        let n = zt(e),
            r = t ? t.url(n) : n;
        try {
            let o = await fetch(r, {
                credentials: "include",
                ...t ? {
                    headers: t.authHeaders()
                } : {}
            });
            if (!o.ok) throw new Error(`HTTP ${o.status}`);
            let i = await o.json(),
                d = {
                    robloxLocaleId: ut(i.generalExperience),
                    gameLocaleId: ut(i.ugc)
                };
            if (!d.robloxLocaleId) throw new Error("response did not contain generalExperience.locale");
            return console.log(`[Locale] Account locales loaded: Roblox=${d.robloxLocaleId}, UGC=${d.gameLocaleId||"<fallback>"}`), d
        } catch (o) {
            return console.warn("[Locale] Account locale fetch failed; engine defaults will be used:", o), {
                robloxLocaleId: "",
                gameLocaleId: ""
            }
        }
    }

    function Xt(e) {
        let n = `; ${document.cookie}`.split(`; ${e}=`);
        return n.length === 2 ? n.pop()?.split(";").shift() ?? null : null
    }
    var Yt = "RBXEventTrackerV2",
        Qt = (() => {
            let e = Xt(Yt);
            return e == null ? null : new URLSearchParams(e).get("browserid")
        })();
    console.log(`Loading WasmPlayer: Engine Base URL is ${H}, channel ${N.channel??"<none>"}`);
    console.log(`Loading WasmPlayer: Page Base URL is ${Te}`);
    var Me = `${H}/WebClient.js`,
        Zt = (() => {
            let e = new URL(N.workerStubUrl ?? `${Te}/stub.js`);
            return e.searchParams.set("src", Me), e.href
        })(),
        ge = {
            fileLocations: {
                "WebClient.js": Me,
                "WebClient.wasm": `${H}/WebClient.wasm`,
                "WebClient.fsindex.txt": `${H}/WebClient.fsindex.txt`,
                "audio-processor-fast.js": `${H}/audio-processor-fast.js`,
                "stub.js": Zt
            }
        },
        re = e => {
            let t = new URL(Me).origin;
            return e == "stub.js" && Te == t && (console.log("Redirecting WebWorker to primary script"), e = "WebClient.js"), console.log(`${e} ${ge.fileLocations[e]}`), ge.fileLocations[e]
        },
        ke = null,
        Ae = null,
        en = [".br", ".gz", ""],
        mt = [0, 97, 115, 109];
    async function tn(e) {
        let t = [],
            n = 0;
        for (; n < mt.length;) {
            let {
                done: i,
                value: d
            } = await e.read();
            if (i) break;
            t.push(d), n += d.length
        }
        let r = new Uint8Array(n),
            o = 0;
        for (let i of t) r.set(i, o), o += i.length;
        return r
    }
    async function nn(e) {
        let t;
        for (let n of en) {
            let r = `${e}${n}`;
            try {
                console.log(`[wasm] requesting ${r}`);
                let o = await fetch(r);
                if (!o.ok || !o.body) throw o.body?.cancel(), new Error(`HTTP ${o.status}`);
                let i = o.body.getReader(),
                    d = await tn(i);
                if (!mt.every((a, u) => d[u] === a)) throw i.cancel(), new Error(`not decoded to WASM (Content-Encoding: ${o.headers.get("Content-Encoding")??"<absent or not exposed>"})`);
                let l = new ReadableStream({
                    start(a) {
                        a.enqueue(d)
                    },
                    async pull(a) {
                        let {
                            done: u,
                            value: g
                        } = await i.read();
                        u ? a.close() : a.enqueue(g)
                    },
                    cancel(a) {
                        return i.cancel(a)
                    }
                });
                return console.log(`[wasm] using ${r} (HTTP ${o.status}, Content-Encoding: ${o.headers.get("Content-Encoding")??"<absent or not exposed>"}, Content-Length: ${o.headers.get("Content-Length")??"<absent>"})`), {
                    url: r,
                    precompressed: n !== "",
                    resp: o,
                    body: l
                }
            } catch (o) {
                console.warn(`[wasm] skipping ${r}: ${o instanceof Error?o.message:o}`), t = o
            }
        }
        throw new Error(`WebClient.wasm fetch failed: ${t instanceof Error?t.message:t}`)
    }

    function gt(e) {
        return (async () => {
            let {
                url: t,
                precompressed: n,
                resp: r,
                body: o
            } = await nn(e);
            Ae = t;
            let i = n || r.headers.get("Content-Encoding") ? 0 : Number(r.headers.get("Content-Length")) || 0,
                d = 0,
                l = !1,
                a = 0,
                u = () => {
                    l || (i && d > i && (i = 0), f.setDownloadProgress(d, i), a = requestAnimationFrame(u))
                };
            a = requestAnimationFrame(u);
            let g = new TransformStream({
                    transform(E, S) {
                        d += E.length, S.enqueue(E)
                    }
                }),
                h = new Response(o.pipeThrough(g), {
                    headers: {
                        "Content-Type": "application/wasm"
                    }
                });
            try {
                return await WebAssembly.compileStreaming(h)
            } finally {
                l = !0, cancelAnimationFrame(a), f.clearStatus()
            }
        })()
    }

    function on() {
        if (!Ae) return D.unknown;
        let e = performance.getEntriesByName(new URL(Ae, document.baseURI).href, "resource")[0];
        return !e || e.responseStart === 0 || e.decodedBodySize === 0 ? D.unknown : e.deliveryType === "cache" ? D.hit : e.deliveryType === "" ? D.miss : D.unknown
    }
    async function pt(e, t, n, r, o, i, d, l, a, u, g, h) {
        var E = document.getElementById("server"),
            S = document.getElementById("proxyenabled");
        E.innerText = t, S.innerText = d ? "Enabled" : "Disabled";
        let k = Ot() ? at(window.location.search) : {},
            W = k.renderer !== void 0 ? k.renderer === "webgpu" : Ut();
        k.renderer !== void 0 && (i.applicationSettings.FFlagWasmPreferWebGPU = W ? "True" : "False"), console.info(`[WasmPlayer] Selected ${W?"WebGPU":"WebGL"}`);
        let A = W ? await st() : void 0;
        if (!W) {
            let b = e.getContext("webgl2", {
                powerPreference: "high-performance"
            }).getSupportedExtensions();
            console.log("Available WebGL Extensions:"), console.log(b), b.forEach(x => console.log(`- ${x}`))
        }
        let V = {
                WebLogin: "2",
                RobloxLocaleId: o.robloxLocaleId,
                GameLocaleId: o.gameLocaleId
            },
            F = parseInt(i.applicationSettings.FIntWasmMemoryPages ?? "32768"),
            ie = F * (64 * 1024);
        console.log(`Wasm Memory Bytes = ${ie} Pages = ${F}`);
        let pe = new WebAssembly.Memory({
                initial: F,
                maximum: F,
                shared: !0
            }),
            q = await Bt,
            C = performance.now();
        console.log(`[WASM-TIMING] createWebClient starting at ${C.toFixed(1)}ms from page load`);
        var s = {
            wasmMemory: pe,
            preinitializedWebGPUDevice: A,
            hostInfo: q,
            locateFile: re,
            mainScriptUrlOrBlob: re("stub.js"),
            instantiateWasm: (m, b) => ((ke ?? gt(ge.fileLocations["WebClient.wasm"])).then(R => WebAssembly.instantiate(R, m).then(K => b(K, R))).catch(R => {
                console.error("[wasm] instantiate failed", R), f.showFailure("Unable to start Roblox. Check the console and reload.")
            }), {}),
            audioProcessorUrl: re("audio-processor-fast.js"),
            encoder: new TextEncoder,
            decoder: new TextDecoder,
            fontMap: {},
            onAbort: G,
            markEngineFaulted: G,
            preInit: [function() {
                let m = performance.now();
                window.__wasmPreInitTime = m, console.log(`[WASM-TIMING] preInit (before global ctors): +${(m-C).toFixed(1)}ms`)
            }],
            preRun: [function() {
                let m = performance.now();
                console.log(`[WASM-TIMING] preRun (before main): +${(m-C).toFixed(1)}ms`)
            }],
            onRuntimeInitialized: function() {
                let m = performance.now(),
                    b = window.__wasmPreInitTime ?? C;
                console.log(`[WASM-TIMING] onRuntimeInitialized: +${(m-C).toFixed(1)}ms total, ${(m-b).toFixed(1)}ms since preInit (includes global ctors)`), i.applicationSettings.FFlagWasmDeeplinkGameJoinTimingTelemetry?.toLowerCase() === "true" && (window.__webClientWasmCacheState = on());
                let x = s.cwrap("rbx_fs_add_file", "number", ["string", "array", "number"]),
                    R = s.cwrap("rbx_fs_load_index", "number", ["number", "number"]);
                s.cwrap("rbx_fs_set_base_url", null, ["string"])(H);
                let B = s._malloc(a.length);
                if (!B) throw new Error(`Could not allocate ${a.length} bytes for WebClient.fsindex.txt`);
                s.HEAPU8.set(a, B);
                let X = R(B, a.length);
                if (s._free(B), X < 0) throw new Error("WebClient.fsindex.txt is malformed");
                console.log(`Indexed ${X} assets`);
                let xe = window.__prefetchedAssets;
                if (xe) {
                    let y = s.cwrap("rbx_fs_preload_asset", "number", ["string", "number", "number"]);
                    for (let [L, _] of xe) {
                        let v = new Uint8Array(_),
                            P = s._malloc(v.length);
                        P && (s.HEAPU8.set(v, P), y(L, P, v.length) !== 0 && s._free(P))
                    }
                    console.log(`Preloaded ${xe.size} assets into VFS`), window.__prefetchedAssets = null
                }
                let ae = (y, L) => {
                        let _ = s.encoder.encode(L);
                        x(y, _, _.length)
                    },
                    le = JSON.stringify(V);
                ae("/appData/LocalStorage/appStorage.json", le), ae("/appData/LocalStorage/sitetest1.robloxlabs.com_appStorage.json", le), ae("/appData/LocalStorage/sitetest2.robloxlabs.com_appStorage.json", le), ae("/appData/LocalStorage/sitetest3.robloxlabs.com_appStorage.json", le), s.set_roblox_base_url(`https://${t}/`), u !== null && (s.set_channel(u), console.log(`[WasmPlayer] Engine channel set to "${u||"production"}"`)), s.set_pretend_platform(Re() ? "mobile" : "desktop"), i.applicationSettings.BaseUrl = "https://" + t, s.set_preloaded_flags(JSON.stringify(i)), Ke(s), s.set_account_locales(o.robloxLocaleId, o.gameLocaleId), l && s.set_place_id(l), g !== void 0 && s.set_launch_params(g), h !== void 0 && s.set_authenticated_user_id(h), s.set_browser_tracker_id(Qt ?? "");
                let We = window.robloxWasmHostConfig ?? window.__wasmHostConfig,
                    Fe = (We ? We.canStoreTelemetry : N.canStoreTelemetry) === !0;
                if (Ie() && s.set_can_store_telemetry(Fe), Ie() && Fe) {
                    let y = ot();
                    s.set_session_tracking(y.sessionTrackingId, y.priorSessionExitsJson), window.addEventListener(it, L => {
                        L.detail?.canStoreTelemetry === !1 && (nt(), s._web_client_revoke_telemetry_storage?.())
                    })
                } else(Ie() || Nt()) && ve();
                let Ue = document.getElementById("input-container"),
                    Y = document.getElementById("input-textarea"),
                    Q = document.getElementById("input-input");
                if (Y && Q) {
                    let y = s.cwrap("on_virtual_text_changed", null, ["number", "number", "number"]),
                        L = s.cwrap("on_return_pressed", null, []),
                        _ = v => {
                            let P = v.target,
                                Z = P.value,
                                ee = P.selectionStart ?? 0,
                                ce = P.selectionEnd ?? 0,
                                He = s.encoder.encode(Z.substring(0, ee)).length,
                                ft = ee == ce ? He : s.encoder.encode(Z.substring(0, ce)).length;
                            s.pendingBytes = s.encoder.encode(Z), y(s.pendingBytes.length, He, ft)
                        };
                    Y.addEventListener("input", _), Y.addEventListener("click", _), Q.addEventListener("input", _), Q.addEventListener("click", _), Q.addEventListener("keydown", v => {
                        v.key === "Enter" && (v.preventDefault(), L())
                    }), Y.addEventListener("keydown", v => {
                        if (v.key !== "Enter") return;
                        !!s.currentInputMultiline || (v.preventDefault(), L())
                    }), Ue !== null && (s.inputContainer = Ue), s.textAreaElement = Y, s.inputElement = Q
                } else console.error('Could not find element with id "input-textarea" or "input-input"');
                document.addEventListener("fullscreenchange", () => {
                    s.notify_fullscreen_change(!!document.fullscreenElement)
                });

                function Oe() {
                    let y = `(resolution: ${window.devicePixelRatio}dppx)`;
                    window.matchMedia(y).addEventListener("change", function() {
                        console.log("pixel ratio change observed"), s.update_pixel_ratio(s.getEffectiveDevicePixelRatio()), Oe()
                    }, {
                        once: !0
                    })
                }
                if (Oe(), "virtualKeyboard" in navigator) {
                    let y = navigator.virtualKeyboard,
                        L = s.cwrap("update_virtual_keyboard_bounds", null, ["number", "number", "number", "number"]);
                    y.overlaysContent = !0, y.addEventListener("geometrychange", _ => {
                        let {
                            left: v,
                            bottom: P,
                            width: Z,
                            height: ee
                        } = _.target.boundingRect, ce = P - ee;
                        L(v, ce, Z, ee)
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
                var R;
                if ((R = s.setStatus).last ?? (R.last = {
                        time: Date.now(),
                        text: ""
                    }), m !== s.setStatus.last.text) {
                    var b = m.match(/([^(]+)\((\d+(\.\d+)?)\/(\d+)\)/),
                        x = Date.now();
                    if (!(b && x - s.setStatus.last.time < 30))
                        if (s.setStatus.last.time = x, s.setStatus.last.text = m, b) {
                            let K = b[1].trim(),
                                B = Number(b[2]),
                                X = Number(b[4]);
                            f.setStatus(X > 0 ? `${K} ${Math.round(B/X*100)}%` : K)
                        } else m ? f.setStatus(m) : f.clearStatus()
                }
            },
            totalDependencies: 0,
            monitorRunDependencies: m => {
                s.totalDependencies = Math.max(s.totalDependencies, m), s.setStatus(m ? "Preparing... (" + (s.totalDependencies - m) + "/" + s.totalDependencies + ")" : "All downloads complete.")
            },
            logReadFiles: !0,
            saveIxpSettings: Xe
        };
        let J = ["pointerdown", "keydown", "touchstart"],
            z = () => {
                for (let m of J) window.removeEventListener(m, z, !0);
                try {
                    s.resume_audio()
                } catch {}
            };
        for (let m of J) window.addEventListener(m, z, {
            capture: !0,
            passive: !0
        });
        let he = navigator.userAgentData?.mobile ?? /Mobi|Android/i.test(navigator.userAgent),
            c = parseFloat(new URLSearchParams(window.location.search).get("renderScale") || ""),
            p = Number.isFinite(c) && c > 0,
            U = p ? c : 1,
            I = p ? 1 / 0 : he ? 1.31 : 1 / 0;
        s.getEffectiveDevicePixelRatio = () => Math.min(window.devicePixelRatio || 1, I) * U, s.isMobileDevice = () => he;
        let O = !1;
        new ResizeObserver(() => {
            O = !0
        }).observe(e), s.applyPendingResize = () => {
            if (!O) return !1;
            O = !1;
            let m = s.getEffectiveDevicePixelRatio();
            return e.width = Math.round(e.clientWidth * m), e.height = Math.round(e.clientHeight * m), !0
        }, window.onerror = () => {
            f.showFailure("Roblox encountered a problem. Check the console and reload."), s.setStatus = m => {
                m && console.error("[post-exception status] " + m)
            }
        }, window.Module = s;
        let we = await createWebClient(s),
            se = performance.now();
        return console.log(`[WASM-TIMING] createWebClient resolved: +${(se-C).toFixed(1)}ms total`), we
    }
    window.__resolveGameExit = e => {
        console.log("[WasmPlayer] gameExit (no listener):", e)
    };
    var j = window;
    j.__downloadMicroProfile = (e, t, n) => {
        let r = new Blob([e], {
                type: n
            }),
            o = URL.createObjectURL(r),
            i = document.createElement("a");
        i.href = o, i.download = t, i.style.display = "none", document.body.appendChild(i), i.click(), i.remove(), setTimeout(() => URL.revokeObjectURL(o), 6e4)
    };
    j.startMicroProfile = () => {
        if (!window.Module?.start_microprofile_capture) {
            console.error("[MicroProfile] engine not ready");
            return
        }
        window.Module.start_microprofile_capture(), console.log("[MicroProfile] capture started")
    };
    j.stopMicroProfile = () => {
        if (!window.Module?.stop_microprofile_capture) {
            console.error("[MicroProfile] engine not ready");
            return
        }
        window.Module.stop_microprofile_capture(), console.log("[MicroProfile] capture stopped")
    };
    j.dumpMicroProfile = async (e = 5, t = 600) => {
        if (!window.Module?.dump_microprofile_html) {
            console.error("[MicroProfile] engine not ready");
            return
        }
        let n = !1;
        e > 0 && (window.Module.start_microprofile_capture(), n = !0, console.log(`[MicroProfile] capturing for ${e}s, then dumping...`), await new Promise(a => setTimeout(a, e * 1e3)));
        let r = performance.now(),
            o = window.Module.dump_microprofile_html(t),
            i = (performance.now() - r).toFixed(0);
        if (n && window.Module.stop_microprofile_capture(), !o || o.length === 0) {
            console.error("[MicroProfile] empty dump \u2014 capture may not have been active");
            return
        }
        console.log(`[MicroProfile] dumped ${(o.length/1024).toFixed(0)}KB in ${i}ms`), j.__lastMicroProfileHtml = o;
        let l = `MicroProfile_${new Date().toISOString().replace(/[:.]/g,"-")}.html`;
        j.__downloadMicroProfile?.(o, l, "text/html;charset=utf-8"), console.log(`[MicroProfile] triggered download: ${l}
[MicroProfile] desktop chrome://inspect alternative: copy(window.__lastMicroProfileHtml)`)
    };
    var rn = ["rbxPerfDeviceId.v1", "rbxDeviceProbe.v1", "rbxPerfSamples.v1"];

    function sn() {
        try {
            for (let e of rn) localStorage.removeItem(e)
        } catch {}
    }

    function an(e) {
        console.error("[WasmPlayer] non-clean exit, keeping tab open:", e);
        let t = document.createElement("div");
        t.style.cssText = ["position:fixed", "inset:0", "z-index:1000", "background:rgba(0,0,0,0.85)", "color:#fff", "font-family:monospace", "font-size:14px", "display:flex", "flex-direction:column", "align-items:center", "justify-content:center", "padding:24px", "gap:12px", "text-align:center"].join(";");
        let n = document.createElement("div");
        n.textContent = e.reason === "crash" ? "Engine crashed" : `Exit: ${e.reason}`, n.style.cssText = "font-size:20px;font-weight:bold;color:#ff7070";
        let r = document.createElement("pre"),
            o = [e.errorType ? `type: ${e.errorType}` : null, e.errorMessage ? `message: ${e.errorMessage}` : null, e.statusCode !== void 0 ? `statusCode: ${e.statusCode}` : null].filter(Boolean);
        r.textContent = o.join(`
`) || "(no details)", r.style.cssText = "max-width:80vw;max-height:50vh;overflow:auto;white-space:pre-wrap;text-align:left;background:#111;padding:12px;border-radius:6px";
        let i = document.createElement("div");
        i.textContent = "Open devtools console for full logs. The tab is intentionally left open.", i.style.cssText = "opacity:0.75";
        let d = document.createElement("div");
        d.style.cssText = "display:flex;gap:8px";
        let l = document.createElement("button");
        l.textContent = "Reload", l.onclick = () => window.location.reload();
        let a = document.createElement("button");
        a.textContent = "Close tab", a.onclick = () => {
            window.close(), window.location.replace("about:blank")
        };
        for (let u of [l, a]) u.style.cssText = "padding:6px 14px;font:inherit;cursor:pointer";
        d.append(l, a), t.append(n, r, i, d), document.body.appendChild(t)
    }
    async function ln(e) {
        try {
            let t = await e.json();
            if (typeof t.id == "number" && Number.isSafeInteger(t.id) && t.id > 0) return t.id;
            console.warn("[Auth] /v1/users/authenticated response has no usable id")
        } catch (t) {
            console.warn("[Auth] Failed to read /v1/users/authenticated response:", t)
        }
    }
    async function cn(e) {
        let t = !1,
            n = new Promise(r => {
                window.__resolveGameExit = o => {
                    t || (t = !0, r(o))
                }
            });
        return await pt(e.canvas, e.robloxBaseUrl, e.websiteBaseUrl, e.authCookie, e.accountLocales, e.flags, e.enableProxy, e.placeId, e.assetIndex, e.channel, e.launchJson, e.authenticatedUserId), n
    }(async () => {
        let e = await qt();
        if (e.kind === "contended") {
            Gt();
            return
        }
        e.kind === "unavailable" ? console.warn("[WasmPlayer] Tab mutex unavailable; continuing without cross-tab coordination.") : console.log(`[WasmPlayer] Acquired tab mutex via ${e.mechanism}`);
        let t = performance.now(),
            n = 0;
        setInterval(() => {
            let c = performance.now(),
                p = (c - t).toFixed(1);
            t = c, console.log(`[MAIN] heartbeat #${++n} t=${c.toFixed(1)}ms delta=${p}ms`)
        }, 500), window.addEventListener("unhandledrejection", c => {
            let p = c.reason;
            if (console.error("[UNHANDLED-REJECTION]", p), p && p.stack && console.error("[UNHANDLED-REJECTION stack]", p.stack), p && typeof p == "object")
                for (let U of Object.getOwnPropertyNames(p)) console.error("  ." + U + " =", p[U]);
            window.Module?._web_client_record_browser_event?.(ye.unhandledRejection)
        }), window.addEventListener("error", c => {
            console.error("[WINDOW-ERROR]", c.message, c.filename + ":" + c.lineno + ":" + c.colno), c.error && c.error.stack && console.error("[WINDOW-ERROR stack]", c.error.stack), window.Module?._web_client_record_browser_event?.(ye.jsError)
        }), sn();
        let r = new URLSearchParams(window.location.search),
            o = window.location.hostname,
            i = o == "roblox.com" || o.endsWith(".roblox.com") || o.endsWith(".robloxlabs.com"),
            d = T[dt].websiteHost,
            l = w?.baseUrl ?? d,
            a = r.has("placeId") ? Number(r.get("placeId")) : void 0,
            u = a !== void 0 && Number.isSafeInteger(a) && a > 0 ? a : void 0,
            g = N.channel,
            h = Ve(dt, g).then(c => (w && Object.assign(c.applicationSettings, w.getFlagOverrides()), Re() || (c.applicationSettings.FFlagHideCursorForNonMouseUsers = "False"), Je(c), c)),
            E;
        if (i && !u && (r.has("userId") && (await h, ct() && (E = Ce(window.location.search, u))), E?.userId === void 0)) {
            window.location.replace(`https://${d}`);
            return
        }
        let S = i ? void 0 : w?.apiProxy;
        f.prepare(u), f.setStatus(u ? "Preparing experience\u2026" : "Preparing Roblox\u2026"), u && f.loadExperience(u, {
            robloxBaseUrl: l,
            proxy: S
        }), window.__onDefaultLoadingScreenRemoved = () => f.dismissAfterRenderedFrame();
        var k = document.getElementById("canvas");
        console.log(window.devicePixelRatio), ke = gt(ge.fileLocations["WebClient.wasm"]), ke.catch(c => {
            console.error("[wasm] engine load failed", c), f.showFailure("Failed to load Roblox. Please reload the page.")
        }), await (c => new Promise((p, U) => {
            let I = document.createElement("script");
            I.crossOrigin = "anonymous", I.src = c, I.onload = () => p(I), I.onerror = () => U(new Error(`Script load error for ${c}`)), document.head.appendChild(I)
        }))(re("WebClient.js"));
        let A = "",
            V;
        if (i) try {
            let c = await fetch(`https://${d.replace(/^www\./,"users.")}/v1/users/authenticated`, {
                credentials: "include"
            });
            if (!c.ok) {
                console.log("[Auth] No active session, redirecting to login"), window.location.href = `https://${d}/login`;
                return
            }
            V = c
        } catch (c) {
            console.warn("[Auth] Auth check failed, proceeding anyway:", c)
        } else if (w) {
            if (w.authCookie == "" || w.isCookieFromPool()) {
                let p = await w.allocateCookieFromPool();
                if (!p && w.isCookieFromPool() && (console.log("[CookiePool] Lease expired, retrying allocation..."), w.setAuthCookie(""), p = await w.allocateCookieFromPool()), p) console.log(`[CookiePool] Lease active: ${p.username}`), w.setAuthCookie(p.cookie);
                else if (w.authCookie == "") {
                    console.log("[CookiePool] No cookie available, redirecting to settings"), window.location.href = window.location.href.replace("WebClient.html", "WasmSettings.html");
                    return
                }
            } else console.log("[CookiePool] Using user-supplied cookie (skipping pool)");
            A = w.authCookie
        } let F = S !== void 0,
            ie = window.location.origin;
        (window.location + "").replace("/WebClient/WebClient.html", "");
        let pe = Kt(l, S),
            [q, C, s] = await Promise.all([h, fetch(re("WebClient.fsindex.txt")).then(async c => {
                if (!c.ok) throw new Error(`WebClient.fsindex.txt: HTTP ${c.status}`);
                return new Uint8Array(await c.arrayBuffer())
            }), pe]),
            J;
        V && Ht() && (J = await ln(V));
        let z, fe = u !== void 0;
        if (ct() && (E ?? (E = Ce(window.location.search, u)), z = E.launchJson, E.userId !== void 0 && (fe = !0)), q.applicationSettings.FFlagWasmPrefetchAllAssets === "true") {
            let c = lt(C),
                p = window.__prefetchedAssets = new Map;
            await new Promise(I => {
                let O = 0,
                    be = 0,
                    we = 0,
                    se = () => {
                        for (; O < 20 && be < c.length;) {
                            O++;
                            let m = c[be++],
                                b = `${H}${m.path}`;
                            fetch(b).then(x => x.ok ? x.arrayBuffer() : null).then(x => {
                                x && p.set(m.path, x)
                            }).finally(() => {
                                O--, ++we === c.length ? I() : se()
                            })
                        }
                    };
                se()
            }), console.log(`Prefetch completed: ${c.length} assets`)
        } else console.log("No prefetch: assets will be fetched on-demand");
        if (fe) {
            let c = await cn({
                canvas: k,
                robloxBaseUrl: l,
                websiteBaseUrl: ie,
                authCookie: A,
                accountLocales: s,
                flags: q,
                enableProxy: F,
                placeId: u,
                launchJson: z,
                assetIndex: C,
                channel: g,
                authenticatedUserId: J
            });
            window.opener && window.opener.postMessage({
                type: "gameExit",
                ...c
            }, "*"), c.reason === "leave" || c.reason === "native_exit" ? (rt(), f.dismiss(), setTimeout(() => {
                window.close(), window.location.replace("about:blank")
            }, 50)) : c.reason !== "join_failed" && an(c)
        } else await pt(k, l, ie, A, s, q, F, u, C, g), f.dismiss()
    })().catch(e => {
        e instanceof WebAssembly.RuntimeError && G(), console.error("[WasmPlayer] startup failed:", e), f.showFailure("Unable to start Roblox. Check the console and reload.")
    });
})();

;
! function() {
    try {
        var g = globalThis,
            s = new g.Error().stack;
        s && ((g._sentryDebugIds = g._sentryDebugIds || {})[s] = "dfe943d7-2147-55ec-abda-7bb378530657")
    } catch (e) {}
}();
//# debugId=dfe943d7-2147-55ec-abda-7bb378530657