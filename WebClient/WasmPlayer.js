"use strict";
(() => {
    var Ce = {
            jsError: 0,
            unhandledRejection: 1
        },
        q = {
            unknown: 0,
            hit: 1,
            miss: 2
        };
    var F = {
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

    function Je(e) {
        return typeof e == "string" && Object.prototype.hasOwnProperty.call(F, e)
    }

    function ze(e) {
        let t = e.trim().toLowerCase();
        return t === "" || t === "live" || t === "production"
    }
    var _t = {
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

    function j(e, t) {
        return e.match(t)?.[1] ?? ""
    }
    async function St(e) {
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

    function Xe(e, t, n, r) {
        return /Android/i.test(t) || /Android/i.test(e) ? 4 : /iPhone|iPad|iPod/i.test(t) || /iPhone|iPad|iPod/i.test(e) || n === "MacIntel" && r > 1 ? 3 : /Windows/i.test(t) || /Windows NT/i.test(e) ? 1 : /Chrome OS|CrOS/i.test(t) || /CrOS/i.test(e) ? 6 : /Mac/i.test(t) || /Mac OS X/i.test(e) ? 2 : /Linux/i.test(t) || /Linux/i.test(e) ? 5 : 0
    }

    function Ke() {
        let e = navigator,
            t = e.platform || "",
            n = e.userAgentData?.platform || t;
        return Xe(e.userAgent || "", n, t, e.maxTouchPoints || 0)
    }

    function Pt(e, t) {
        switch (t) {
            case 4:
                return j(e, /Android ([\d.]+)/);
            case 3:
                return j(e, /OS ([\d_]+) like Mac OS X/).replace(/_/g, ".");
            case 1:
                return j(e, /Windows NT ([\d.]+)/);
            case 6:
                return j(e, /CrOS \S+ ([\d.]+)/);
            case 2:
                return j(e, /Mac OS X ([\d_.]+)/).replace(/_/g, ".");
            case 5:
            case 0:
                return ""
        }
    }

    function Ct(e) {
        let t = j(e, /Android [^;)]*;\s*([^;)]+?)(?: Build\/[^;)]*)?\)/);
        return t === "K" ? "" : t
    }

    function It(e, t) {
        let n;
        return (n = e.match(/SamsungBrowser\/([\d.]+)/)) ? ["SamsungInternet", n[1]] : (n = e.match(/(?:OPR|Opera|OPX)\/([\d.]+)/)) ? ["Opera", n[1]] : (n = e.match(/Edg(?:A|iOS)?\/([\d.]+)/)) ? ["Edg", n[1]] : (n = e.match(/(?:Firefox|FxiOS)\/([\d.]+)/)) ? ["Firefox", n[1]] : (n = e.match(/Chromium\/([\d.]+)/)) ? ["Chromium", n[1]] : (n = e.match(/(?:Chrome|CriOS)\/([\d.]+)/)) ? [t.includes("Chromium") && !t.includes("Google Chrome") ? "Chromium" : "Chrome", n[1]] : (n = e.match(/Version\/([\d.]+).*Safari/)) ? ["Safari", n[1]] : ["", ""]
    }
    var kt = {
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
            r = e.platform || "",
            o = await St(n),
            i = o.platform || n?.platform || r,
            l = Xe(t, i, r, e.maxTouchPoints || 0),
            d = l !== 0 && o.platformVersion || Pt(t, l),
            s = o.model || (l === 4 ? Ct(t) : ""),
            [m, w] = It(t, (n?.brands ?? []).map(v => v.brand)),
            c = Et[m],
            f = o.fullVersionList?.find(v => v.brand === c)?.version,
            h = window.devicePixelRatio || 0,
            y = screen.width || 0,
            b = screen.height || 0;
        return {
            hostOS: l,
            osName: _t[l],
            osVersion: ne(d),
            deviceModel: ne(s),
            browserName: m,
            browserVersion: ne(f || w),
            mobile: o.mobile ?? n?.mobile ?? /Mobi/i.test(t),
            screenWidthDip: y,
            screenHeightDip: b,
            screenWidthPx: Math.round(y * h),
            screenHeightPx: Math.round(b * h),
            dpi: Math.round(96 * h)
        }
    }
    var Ye = {
        gpuVendor: "",
        gpuRenderer: ""
    };

    function Mt() {
        let e = document.createElement("canvas").getContext("webgl2");
        if (!e) return Ye;
        try {
            let t = e.getExtension("WEBGL_debug_renderer_info"),
                n = e.getParameter(t ? t.UNMASKED_VENDOR_WEBGL : e.VENDOR),
                r = e.getParameter(t ? t.UNMASKED_RENDERER_WEBGL : e.RENDERER);
            return {
                gpuVendor: ne(String(n ?? "")),
                gpuRenderer: ne(String(r ?? ""))
            }
        } finally {
            e.getExtension("WEBGL_lose_context")?.loseContext()
        }
    }
    async function Qe() {
        let e = navigator,
            t = kt;
        try {
            t = await Lt(e)
        } catch (r) {
            console.warn("[host-info] parsing failed; reporting empty values", r)
        }
        let n = Ye;
        try {
            n = Mt()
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
    var Rt = "WebClientApp",
        Tt = {
            4: "AndroidWebClientApp",
            3: "iOSWebClientApp",
            1: "WindowsWebClientApp",
            2: "MacWebClientApp"
        };
    async function Ze(e, t) {
        let n = {
            applicationSettings: {}
        };
        e in F || console.error(`[ClientSettings] Unknown server environment "${e}" \u2014 defaulting to production flags`);
        let r = e in F ? F[e] : F.prod,
            o = Tt[Ke()] ?? Rt,
            i = `/v2/settings/application/${o}`,
            l = t !== null && !ze(t) ? `${i}/bucket/${encodeURIComponent(t)}` : i,
            d = `https://${r.settingsFlagsHost}${l}`,
            s = `${r.settingsFlagsHost} (${o}, ${e}, ${t||"production"})`;
        try {
            let m = await fetch(d);
            if (m.ok) {
                let w = await m.json();
                if (w?.applicationSettings) return console.log(`[Flags] Fetched ${Object.keys(w.applicationSettings).length} preloaded flag(s) from ${s}`), w;
                console.warn(`[Flags] ${s} returned no applicationSettings; using engine defaults`)
            } else console.warn(`[Flags] ${s} HTTP ${m.status}; using engine defaults`)
        } catch (m) {
            console.warn(`[Flags] ${s} fetch failed; using engine defaults:`, m)
        }
        return n
    }
    var At = ["_PlaceFilter", "_UniverseFilter", "_DataCenterFilter"],
        me = null,
        et = new Set;

    function tt(e) {
        me = {
            ...e.applicationSettings
        }
    }

    function Wt(e) {
        if (me === null) throw new Error(`[FastFlags] ${e} read before initFastFlags`);
        if (!et.has(e)) {
            et.add(e);
            for (let t of At)`${e}${t}` in me && console.warn(`[FastFlags] ${e}${t} is ignored by the frontend; ${e} uses only its unfiltered value`)
        }
        return me[e]
    }

    function P(e) {
        let t = `FFlag${e}`;
        return () => {
            let n = Wt(t);
            return n === "true" || n === "True"
        }
    }
    var nt = "rbxIxpSettings.v1";

    function rt(e) {
        let t = null;
        try {
            t = localStorage.getItem(nt)
        } catch (n) {
            console.warn("[IXP] Could not read the IXP cache:", n)
        }
        t && (e.set_cached_ixp_settings(t), console.log(`[IXP] Loaded cached IXP settings (${t.length} bytes)`))
    }

    function ot(e) {
        try {
            localStorage.setItem(nt, e)
        } catch (t) {
            console.warn("[IXP] Could not write the IXP cache:", t)
        }
    }
    var fe = "rbx.sessionExit.";
    var st = !1;

    function Ft(e) {
        return e === "tabClose" || e === "menuExit" || st && e === "tabHidden"
    }
    var at = "tabClose",
        Ie = !1,
        ke = !1,
        Le = null;

    function it(e) {
        return e instanceof WebAssembly.RuntimeError || e instanceof ErrorEvent
    }

    function V() {
        Ie = !0, Le?.()
    }

    function Ut() {
        return typeof crypto < "u" && typeof crypto.randomUUID == "function" ? crypto.randomUUID() : `${Date.now().toString(36)}-${Math.random().toString(36).slice(2,12)}`
    }

    function lt(e) {
        let t = [];
        for (let n = 0; n < e.length; n++) {
            let r = e.key(n);
            r?.startsWith(fe) && t.push(r)
        }
        return t
    }

    function Ht(e) {
        let t = {},
            n = Date.now();
        for (let r of lt(e)) {
            let o = null;
            try {
                o = JSON.parse(e.getItem(r) ?? "null")
            } catch {
                o = null
            }
            if (!o || !Ft(o.reason) || typeof o.t != "number" || n - o.t > 2592e6) {
                e.removeItem(r);
                continue
            }
            t[r.slice(fe.length)] = o.reason
        }
        return t
    }

    function Me() {
        try {
            let e = window.localStorage;
            for (let t of lt(e)) e.removeItem(t)
        } catch (e) {
            console.warn("[session-exit-marker] failed to clear session exit markers:", e)
        }
    }

    function ct() {
        ke = !0, Me()
    }

    function dt(e = !1) {
        st = e;
        let t = Ut(),
            n = fe + t,
            r;
        try {
            r = window.localStorage
        } catch (s) {
            return console.warn("[session-exit-marker] localStorage unavailable; tab closes will be inferred as crashes:", s), {
                sessionTrackingId: t,
                priorSessionExitsJson: "{}"
            }
        }
        let o = {};
        try {
            o = Ht(r)
        } catch (s) {
            console.warn("[session-exit-marker] failed to read prior session markers:", s)
        }
        window.__clearSessionExitMarker = s => {
            try {
                r.removeItem(fe + s)
            } catch {}
        }, window.addEventListener("error", s => {
            it(s.error) && V()
        }), window.addEventListener("unhandledrejection", s => {
            it(s.reason) && V()
        });
        let i = !1,
            l = !1,
            d = s => {
                try {
                    r.setItem(n, JSON.stringify({
                        reason: s,
                        t: Date.now()
                    }))
                } catch (m) {
                    console.warn("[session-exit-marker] failed to write exit marker:", m)
                }
            };
        if (window.addEventListener("pagehide", () => {
                l = !0, !(Ie || ke) && (i = !1, d(at))
            }), Le = () => {
                if (i) {
                    i = !1;
                    try {
                        r.removeItem(n)
                    } catch {}
                }
            }, e) {
            let s = () => {
                if (document.visibilityState === "hidden") {
                    if (l || Ie || ke || i) return;
                    i = !0, d("tabHidden")
                } else l || Le?.()
            };
            document.addEventListener("visibilitychange", s), s()
        }
        return window.addEventListener("pageshow", s => {
            if (s.persisted) {
                l = !1, i = !1;
                try {
                    r.removeItem(n)
                } catch {}
            }
        }), {
            sessionTrackingId: t,
            priorSessionExitsJson: JSON.stringify(o)
        }
    }

    function ut() {
        at = "menuExit"
    }
    var Re = "wasmhostconfigchange";
    var Ot = P("RenderWebGpuTextureCompressionUnaligned"),
        Bt = P("RenderWebGpuDepth32FloatStencil8"),
        Nt = P("RenderWebGpuDepthClipControl"),
        Dt = P("RenderWebGpuFloat32Blendable");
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
        Ot() && n.push("texture-compression-unaligned"), Bt() && n.push("depth32float-stencil8"), Nt() && n.push("depth-clip-control"), Dt() && n.push("float32-blendable");
        let r = n.filter(i => t.features.has(i) && (i !== "texture-compression-bc-sliced-3d" || t.features.has("texture-compression-bc")));
        console.info("[WebGPU] Feature query:", n.map(i => `${i}=${t.features.has(i)}`).join(", ")), console.info("[WebGPU] Requesting device features:", r.join(", "));
        let o = await t.requestDevice({
            requiredFeatures: r
        });
        return console.info("[WebGPU] Device initialized with features:", [...o.features].sort().join(", ")), o
    }

    function ft(e) {
        let t = new URLSearchParams(e),
            n = {},
            r = t.get("renderer")?.toLowerCase();
        r === "webgl" || r === "webgpu" ? n.renderer = r : r !== void 0 && console.warn(`[RenderQueryParams] Ignoring renderer="${r}"; expected webgl or webgpu`);
        let o = t.get("framePacing")?.toLowerCase();
        return o === "original" || o === "60" || o === "auto" ? n.framePacing = o : o !== void 0 && console.warn(`[RenderQueryParams] Ignoring framePacing="${o}"; expected original, 60 or auto`), n
    }
    var Te = [250, 500, 1e3, 2e3],
        $t = 600,
        re = new URLSearchParams(window.location.search).get("errorPromptModal") !== "0",
        Ae = 1;

    function We(e, t, n) {
        let r = new URL(e.includes("://") ? e : `https://${e}`),
            o = r.hostname.split(".");
        return o[0] === "www" ? o[0] = t : o.unshift(t), r.hostname = o.join("."), r.pathname = n, r.search = "", r.hash = "", r.href
    }

    function Gt(e, t) {
        return new Promise((n, r) => {
            let o = window.setTimeout(n, e);
            t.addEventListener("abort", () => {
                window.clearTimeout(o), r(new DOMException("Loading screen request cancelled", "AbortError"))
            }, {
                once: !0
            })
        })
    }
    var ge = class {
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
            this.showFailureDetails(t, null, "browser", Ae)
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
            }, $t))
        }
        dismissAfterRenderedFrame() {
            this.experienceLoaded = !0, !(this.dismissed || this.dismissAnimationFrame !== null || this.hasEngineFailure()) && (this.dismissAnimationFrame = window.requestAnimationFrame(() => {
                this.dismissAnimationFrame = window.requestAnimationFrame(() => {
                    this.dismissAnimationFrame = null, this.dismiss()
                })
            }))
        }
        showFailureDetails(t, n, r, o, i = null) {
            if (this.hiddenAfterSuccess || o < this.failureSourcePriority || this.experienceLoaded && o <= Ae) return;
            this.failureSourcePriority = o, this.statusPriority = 2, this.dismissed = !1, this.cancelPendingDismissal();
            let l = n !== null && Number.isInteger(n) && n > 0,
                d = t.trim() || "Unable to join the experience.",
                s = l ? `${d}
Error Code: ${n}` : d;
            this.status && (this.status.textContent = s, this.status.removeAttribute("aria-valuenow"), this.status.title = [`Source: ${r}`, ...i !== null ? [`Join status: ${i}`] : []].join("; ")), re && this.errorTitle && (this.errorTitle.textContent = r === "teleport" ? "Teleport Failed" : r === "browser" ? "Error" : "Join Error"), re && this.errorMessage && (this.errorMessage.textContent = d), re && this.errorCode && (this.errorCode.textContent = r === "browser" ? "" : `(Error Code: ${l?n:-1})`), this.errorPanel && (this.errorPanel.hidden = !re), this.root && (this.setRootHidden(!1), this.root.classList.remove("loading-exiting"), this.root.classList.toggle("loading-failed", re), this.root.setAttribute("aria-label", "Unable to join Roblox"), this.root.setAttribute("aria-busy", "false"))
        }
        hasEngineFailure() {
            return this.failureSourcePriority > Ae
        }
        setRootHidden(t) {
            this.root && (this.root.hidden = t, this.root.style.display = t ? "none" : "")
        }
        cancelPendingDismissal() {
            this.dismissAnimationFrame !== null && (window.cancelAnimationFrame(this.dismissAnimationFrame), this.dismissAnimationFrame = null), this.dismissTimeout !== null && (window.clearTimeout(this.dismissTimeout), this.dismissTimeout = null)
        }
        async loadExperienceData(t, n) {
            let r = We(n.robloxBaseUrl, "economy", `/v2/assets/${t}/details`),
                o = We(n.robloxBaseUrl, "apis", `/universes/v1/places/${t}/universe`),
                i = this.fetchJson(r, n).then(d => this.applyProductInfo(d)),
                l = this.fetchJson(o, n).then(async d => {
                    if (typeof d.universeId != "number" || d.universeId <= 0) return;
                    let s = We(n.robloxBaseUrl, "thumbnails", "/"),
                        m = new URL("/v1/games/icons", s);
                    m.search = new URLSearchParams({
                        universeIds: String(d.universeId),
                        returnPolicy: "PlaceHolder",
                        size: "256x256",
                        format: "Png",
                        isCircular: "false"
                    }).toString();
                    let w = new URL("/v1/games/multiget/thumbnails", s);
                    w.search = new URLSearchParams({
                        universeIds: String(d.universeId),
                        countPerUniverse: "1",
                        defaults: "true",
                        size: "768x432",
                        format: "Png",
                        isCircular: "false"
                    }).toString(), await Promise.all([this.reportPresentationFailure("experience icon", this.fetchThumbnailUrl(m.href, n, c => c.data?.[0]).then(c => this.applyImage(this.icon, this.iconShell, c))), this.reportPresentationFailure("experience background", this.fetchThumbnailUrl(w.href, n, c => c.data?.[0]?.thumbnails?.[0]).then(c => this.applyImage(this.background, this.background?.parentElement ?? null, c)))])
                });
            await Promise.all([this.reportPresentationFailure("experience details", i), this.reportPresentationFailure("experience artwork", l)])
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
            for (let o = 0; o <= Te.length; ++o) {
                let i = r(await this.fetchJson(t, n));
                if (i?.state === "Completed" && typeof i.imageUrl == "string") return i.imageUrl;
                if (i?.state !== "Pending" || o === Te.length) throw new Error(`${new URL(t).pathname} returned thumbnail state ${String(i?.state)}`);
                await Gt(Te[o], this.abortController.signal)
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
    var Fe = `rbxfsindex 1
`;

    function gt(e) {
        let t = new TextDecoder;
        if (t.decode(e.subarray(0, Fe.length)) !== Fe) throw new Error("WebClient.fsindex.txt: unsupported header");
        let n = [],
            r = new Uint8Array(0),
            o = Fe.length,
            i = d => {
                let s = e.indexOf(d, o);
                if (s < 0) throw new Error("WebClient.fsindex.txt: truncated line");
                let m = e.subarray(o, s);
                return o = s + 1, m
            },
            l = d => {
                let s = t.decode(d);
                if (!/^[0-9]+$/.test(s)) throw new Error("WebClient.fsindex.txt: malformed line");
                return Number(s)
            };
        for (; o < e.length;) {
            let d = l(i(9)),
                s = i(9);
            if (s.includes(10)) throw new Error("WebClient.fsindex.txt: malformed line");
            let m = l(i(10));
            if (d > r.length) throw new Error("WebClient.fsindex.txt: malformed line");
            let w = new Uint8Array(d + s.length);
            w.set(r.subarray(0, d)), w.set(s, d), n.push({
                path: t.decode(w),
                size: m
            }), r = w
        }
        return n
    }

    function qt(e, t) {
        if (t === null) return;
        let n = Number(t);
        if (Number.isSafeInteger(n) && n > 0) return n;
        console.warn(`[LaunchParams] Ignoring ${e}="${t}"; expected a positive integer`)
    }

    function Ue(e, t) {
        let n = new URLSearchParams(e),
            r = s => n.get(s) || void 0,
            o = qt("userId", n.get("userId"));
        if (t === void 0 && o === void 0) return {};
        let i = {
                userId: o?.toString(),
                launchData: r("launchData")
            },
            l = {
                gameInstanceId: r("gameInstanceId"),
                accessCode: r("accessCode"),
                linkCode: r("linkCode") ?? r("privateServerLinkCode")
            };
        t !== void 0 ? Object.assign(i, l) : Object.values(l).some(s => s !== void 0) && console.warn("[LaunchParams] Ignoring server parameters without a placeId; following userId");
        let d = {};
        for (let [s, m] of Object.entries(i)) m !== void 0 && (d[s] = m);
        return Object.keys(d).length === 0 ? {
            userId: o
        } : (t !== void 0 && (d.placeId = t.toString()), {
            userId: o,
            launchJson: JSON.stringify(d)
        })
    }
    Error.stackTraceLimit = 1 / 0;
    var jt = P("WasmPreferWebGPU"),
        Vt = P("WebClientRenderQueryParams"),
        pt = P("WebClientDeepLinkLaunchParams"),
        Jt = P("WebClientStartRealtimeOnStartup"),
        pe = P("WebSessionTrackingPersistence2"),
        zt = P("WebPurgeSessionTrackingWhenDisabled"),
        ht = P("WebNextLaunchCrashTelemetry"),
        Xt = P("WebSessionTrackingHiddenTabExit"),
        He = P("WASMWebKeyboardRefactor"),
        Kt = Qe(),
        _ = new ge;
    window.__onEngineLoadingStatus = e => {
        e.kind === "failure" ? (console.error("[LoadingScreen] Engine failure:", e), _.showEngineFailure(e)) : e.message.trim() ? _.setEngineStatus(e.message) : _.clearEngineStatus()
    };

    function De() {
        return navigator.userAgent.includes("Android")
    }
    if (!De()) document.querySelector("#canvas").classList.add("fullscreencanvas");
    else {
        let e = document.createElement("meta");
        e.name = "viewport", e.content = "width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0", document.getElementsByTagName("head")[0].appendChild(e), document.querySelector("#canvas").classList.add("mobilecanvas")
    }
    var D = (() => {
            let e = window.__wasmLoaderContext;
            if (!e) throw new Error("window.__wasmLoaderContext is missing; WasmPlayer.js must be loaded by WasmLoader.js");
            return e
        })(),
        N = D.engineBase,
        bt = Je(D.server) ? D.server : "prod",
        k = window.__wasmDevSettings,
        $e = window.location.origin,
        Yt = "roblox-webclient-active",
        oe = "roblox-webclient-active-tab-v1";

    function Qt() {
        return typeof crypto.randomUUID == "function" ? crypto.randomUUID() : `${Date.now().toString(36)}-${Math.random().toString(36).slice(2)}`
    }

    function Oe(e) {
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

    function Zt() {
        let e = document.getElementById("loading-overlay");
        e?.classList.add("tab-lock-contended"), e?.setAttribute("aria-busy", "false"), document.getElementById("canvas")?.classList.add("tab-lock-contended");
        let t = document.getElementById("status");
        t && (t.textContent = "Roblox is already running in another tab. Close that tab, then reload this one.")
    }
    async function en() {
        return "locks" in navigator ? new Promise(e => {
            let t = !1,
                n = r => {
                    t || (t = !0, e(r))
                };
            navigator.locks.request(Yt, {
                ifAvailable: !0
            }, r => {
                if (r === null) {
                    n("contended");
                    return
                }
                let o, i = new Promise(l => {
                    o = l
                });
                return n({
                    release: o
                }), i
            }).catch(r => {
                console.warn("[WasmPlayer] navigator.locks failed; trying localStorage lease:", r), n(null)
            })
        }) : null
    }

    function tn() {
        let e;
        try {
            if (e = window.localStorage, Oe(e.getItem(oe)) !== null) return {
                kind: "contended"
            }
        } catch (o) {
            return console.warn("[WasmPlayer] localStorage is unavailable for tab coordination:", o), {
                kind: "unavailable"
            }
        }
        let t = Qt(),
            n = !1,
            r = () => {
                if (!n) {
                    n = !0;
                    try {
                        Oe(e.getItem(oe))?.ownerId === t && e.removeItem(oe)
                    } catch (o) {
                        console.warn("[WasmPlayer] Failed to release localStorage tab lock:", o)
                    }
                }
            };
        try {
            if (e.setItem(oe, JSON.stringify({
                    ownerId: t
                })), Oe(e.getItem(oe))?.ownerId !== t) return {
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
    async function nn() {
        let e = await en();
        return e === "contended" ? {
            kind: "contended"
        } : e !== null ? {
            kind: "acquired",
            lease: e,
            mechanism: "navigator-locks"
        } : tn()
    }
    var rn = "/v1/locales/user-localization-locus-supported-locales";

    function on(e) {
        let t = new URL(e.includes("://") ? e : `https://${e}`),
            n = t.hostname.split(".");
        return n[0] === "www" ? n[0] = "locale" : n[0] !== "locale" && n.unshift("locale"), t.hostname = n.join("."), t.pathname = rn, t.search = "", t.hash = "", t.href
    }

    function wt(e) {
        if (typeof e != "object" || e === null) return "";
        let t = e.locale;
        return typeof t == "string" ? t.trim() : ""
    }
    async function sn(e, t) {
        let n = on(e),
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
                l = {
                    robloxLocaleId: wt(i.generalExperience),
                    gameLocaleId: wt(i.ugc)
                };
            if (!l.robloxLocaleId) throw new Error("response did not contain generalExperience.locale");
            return console.log(`[Locale] Account locales loaded: Roblox=${l.robloxLocaleId}, UGC=${l.gameLocaleId||"<fallback>"}`), l
        } catch (o) {
            return console.warn("[Locale] Account locale fetch failed; engine defaults will be used:", o), {
                robloxLocaleId: "",
                gameLocaleId: ""
            }
        }
    }

    function an(e) {
        let n = `; ${document.cookie}`.split(`; ${e}=`);
        return n.length === 2 ? n.pop()?.split(";").shift() ?? null : null
    }
    var ln = "RBXEventTrackerV2",
        cn = (() => {
            let e = an(ln);
            return e == null ? null : new URLSearchParams(e).get("browserid")
        })();
    console.log(`Loading WasmPlayer: Engine Base URL is ${N}, channel ${D.channel??"<none>"}`);
    console.log(`Loading WasmPlayer: Page Base URL is ${$e}`);
    var Ge = `${N}/WebClient.js`,
        dn = (() => {
            let e = new URL(D.workerStubUrl ?? `${$e}/stub.js`);
            return e.searchParams.set("src", Ge), e.href
        })(),
        he = {
            fileLocations: {
                "WebClient.js": Ge,
                "WebClient.wasm": `${N}/WebClient.wasm`,
                "WebClient.fsindex.txt": `${N}/WebClient.fsindex.txt`,
                "audio-processor-fast.js": `${N}/audio-processor-fast.js`,
                "stub.js": dn
            }
        },
        ie = e => {
            let t = new URL(Ge).origin;
            return e == "stub.js" && $e == t && (console.log("Redirecting WebWorker to primary script"), e = "WebClient.js"), console.log(`${e} ${he.fileLocations[e]}`), he.fileLocations[e]
        },
        Be = null,
        Ne = null,
        un = [".br", ".gz", ""],
        yt = [0, 97, 115, 109];
    async function mn(e) {
        let t = [],
            n = 0;
        for (; n < yt.length;) {
            let {
                done: i,
                value: l
            } = await e.read();
            if (i) break;
            t.push(l), n += l.length
        }
        let r = new Uint8Array(n),
            o = 0;
        for (let i of t) r.set(i, o), o += i.length;
        return r
    }
    async function fn(e) {
        let t;
        for (let n of un) {
            let r = `${e}${n}`;
            try {
                console.log(`[wasm] requesting ${r}`);
                let o = await fetch(r);
                if (!o.ok || !o.body) throw o.body?.cancel(), new Error(`HTTP ${o.status}`);
                let i = o.body.getReader(),
                    l = await mn(i);
                if (!yt.every((s, m) => l[m] === s)) throw i.cancel(), new Error(`not decoded to WASM (Content-Encoding: ${o.headers.get("Content-Encoding")??"<absent or not exposed>"})`);
                let d = new ReadableStream({
                    start(s) {
                        s.enqueue(l)
                    },
                    async pull(s) {
                        let {
                            done: m,
                            value: w
                        } = await i.read();
                        m ? s.close() : s.enqueue(w)
                    },
                    cancel(s) {
                        return i.cancel(s)
                    }
                });
                return console.log(`[wasm] using ${r} (HTTP ${o.status}, Content-Encoding: ${o.headers.get("Content-Encoding")??"<absent or not exposed>"}, Content-Length: ${o.headers.get("Content-Length")??"<absent>"})`), {
                    url: r,
                    precompressed: n !== "",
                    resp: o,
                    body: d
                }
            } catch (o) {
                console.warn(`[wasm] skipping ${r}: ${o instanceof Error?o.message:o}`), t = o
            }
        }
        throw new Error(`WebClient.wasm fetch failed: ${t instanceof Error?t.message:t}`)
    }

    function xt(e) {
        return (async () => {
            let {
                url: t,
                precompressed: n,
                resp: r,
                body: o
            } = await fn(e);
            Ne = t;
            let i = n || r.headers.get("Content-Encoding") ? 0 : Number(r.headers.get("Content-Length")) || 0,
                l = 0,
                d = !1,
                s = 0,
                m = () => {
                    d || (i && l > i && (i = 0), _.setDownloadProgress(l, i), s = requestAnimationFrame(m))
                };
            s = requestAnimationFrame(m);
            let w = new TransformStream({
                    transform(f, h) {
                        l += f.length, h.enqueue(f)
                    }
                }),
                c = new Response(o.pipeThrough(w), {
                    headers: {
                        "Content-Type": "application/wasm"
                    }
                });
            try {
                return await WebAssembly.compileStreaming(c)
            } finally {
                d = !0, cancelAnimationFrame(s), _.clearStatus()
            }
        })()
    }

    function gn() {
        if (!Ne) return q.unknown;
        let e = performance.getEntriesByName(new URL(Ne, document.baseURI).href, "resource")[0];
        return !e || e.responseStart === 0 || e.decodedBodySize === 0 ? q.unknown : e.deliveryType === "cache" ? q.hit : e.deliveryType === "" ? q.miss : q.unknown
    }
    async function vt(e, t, n, r, o, i, l, d, s, m, w, c, f) {
        var h = document.getElementById("server"),
            y = document.getElementById("proxyenabled");
        h.innerText = t, y.innerText = l ? "Enabled" : "Disabled";
        let b = Vt() ? ft(window.location.search) : {},
            v = b.renderer !== void 0 ? b.renderer === "webgpu" : jt();
        b.renderer !== void 0 && (i.applicationSettings.FFlagWasmPreferWebGPU = v ? "True" : "False"), console.info(`[WasmPlayer] Selected ${v?"WebGPU":"WebGL"}`), b.framePacing !== void 0 && (i.applicationSettings.FFlagWebClientRafFramePacing = b.framePacing !== "original" ? "True" : "False", i.applicationSettings.FFlagWebClientRafFramePacingAutoInterval = b.framePacing === "auto" ? "True" : "False", console.info(`[WasmPlayer] Frame pacing from URL: ${b.framePacing}`));
        let z = v ? await mt() : void 0;
        if (!v) {
            let C = e.getContext("webgl2", {
                powerPreference: "high-performance"
            }).getSupportedExtensions();
            console.log("Available WebGL Extensions:"), console.log(C), C.forEach(L => console.log(`- ${L}`))
        }
        let se = {
                WebLogin: "2",
                RobloxLocaleId: o.robloxLocaleId,
                GameLocaleId: o.gameLocaleId
            },
            H = parseInt(i.applicationSettings.FIntWasmMemoryPages ?? "32768"),
            be = H * (64 * 1024);
        console.log(`Wasm Memory Bytes = ${be} Pages = ${H}`);
        let X = new WebAssembly.Memory({
                initial: H,
                maximum: H,
                shared: !0
            }),
            K = await Kt,
            A = performance.now();
        console.log(`[WASM-TIMING] createWebClient starting at ${A.toFixed(1)}ms from page load`);
        var a = {
            installMicroProfileBrowserStreamSupport: pn,
            wasmMemory: X,
            preinitializedWebGPUDevice: z,
            hostInfo: K,
            locateFile: ie,
            mainScriptUrlOrBlob: ie("stub.js"),
            instantiateWasm: (g, C) => ((Be ?? xt(he.fileLocations["WebClient.wasm"])).then(W => WebAssembly.instantiate(W, g).then(Z => C(Z, W))).catch(W => {
                console.error("[wasm] instantiate failed", W), _.showFailure("Unable to start Roblox. Check the console and reload.")
            }), {}),
            audioProcessorUrl: ie("audio-processor-fast.js"),
            encoder: new TextEncoder,
            decoder: new TextDecoder,
            fontMap: {},
            onAbort: V,
            markEngineFaulted: V,
            preInit: [function() {
                let g = performance.now();
                window.__wasmPreInitTime = g, console.log(`[WASM-TIMING] preInit (before global ctors): +${(g-A).toFixed(1)}ms`)
            }],
            preRun: [function() {
                let g = performance.now();
                console.log(`[WASM-TIMING] preRun (before main): +${(g-A).toFixed(1)}ms`)
            }],
            onRuntimeInitialized: function() {
                let g = performance.now(),
                    C = window.__wasmPreInitTime ?? A;
                console.log(`[WASM-TIMING] onRuntimeInitialized: +${(g-A).toFixed(1)}ms total, ${(g-C).toFixed(1)}ms since preInit (includes global ctors)`), i.applicationSettings.FFlagWasmDeeplinkGameJoinTimingTelemetry?.toLowerCase() === "true" && (window.__webClientWasmCacheState = gn());
                let L = a.cwrap("rbx_fs_add_file", "number", ["string", "array", "number"]),
                    W = a.cwrap("rbx_fs_load_index", "number", ["number", "number"]);
                a.cwrap("rbx_fs_set_base_url", null, ["string"])(N);
                let $ = a._malloc(s.length);
                if (!$) throw new Error(`Could not allocate ${s.length} bytes for WebClient.fsindex.txt`);
                a.HEAPU8.set(s, $);
                let ee = W($, s.length);
                if (a._free($), ee < 0) throw new Error("WebClient.fsindex.txt is malformed");
                console.log(`Indexed ${ee} assets`);
                let _e = window.__prefetchedAssets;
                if (_e) {
                    let E = a.cwrap("rbx_fs_preload_asset", "number", ["string", "number", "number"]);
                    for (let [T, M] of _e) {
                        let S = new Uint8Array(M),
                            p = a._malloc(S.length);
                        p && (a.HEAPU8.set(S, p), E(T, p, S.length) !== 0 && a._free(p))
                    }
                    console.log(`Preloaded ${_e.size} assets into VFS`), window.__prefetchedAssets = null
                }
                let le = (E, T) => {
                        let M = a.encoder.encode(T);
                        L(E, M, M.length)
                    },
                    ce = JSON.stringify(se);
                le("/appData/LocalStorage/appStorage.json", ce), le("/appData/LocalStorage/sitetest1.robloxlabs.com_appStorage.json", ce), le("/appData/LocalStorage/sitetest2.robloxlabs.com_appStorage.json", ce), le("/appData/LocalStorage/sitetest3.robloxlabs.com_appStorage.json", ce), a.set_roblox_base_url(`https://${t}/`), m !== null && (a.set_channel(m), console.log(`[WasmPlayer] Engine channel set to "${m||"production"}"`)), a.set_pretend_platform(De() ? "mobile" : "desktop"), i.applicationSettings.BaseUrl = "https://" + t, a.set_preloaded_flags(JSON.stringify(i)), rt(a), a.set_account_locales(o.robloxLocaleId, o.gameLocaleId), d && a.set_place_id(d), w !== void 0 && a.set_launch_params(w), c !== void 0 && a.set_launch_query(c), f !== void 0 && a.set_authenticated_user_id(f), a.set_browser_tracker_id(cn ?? "");
                let qe = window.robloxWasmHostConfig ?? window.__wasmHostConfig,
                    Ee = (qe ? qe.canStoreTelemetry : D.canStoreTelemetry) === !0;
                if ((pe() || ht()) && a.set_can_store_telemetry(Ee), pe() && Ee) {
                    let E = dt(Xt());
                    a.set_session_tracking(E.sessionTrackingId, E.priorSessionExitsJson), window.addEventListener(Re, T => {
                        T.detail?.canStoreTelemetry === !1 && (ct(), a._web_client_revoke_telemetry_storage?.())
                    })
                } else(pe() || zt()) && Me();
                ht() && Ee && !pe() && window.addEventListener(Re, E => {
                    E.detail?.canStoreTelemetry === !1 && a._web_client_revoke_telemetry_storage?.()
                });
                let Se = document.getElementById("input-container"),
                    U = document.getElementById("input-textarea"),
                    G = document.getElementById("input-input");
                if (U && G) {
                    let E = a.cwrap("on_virtual_text_changed", null, ["number", "number", "number"]),
                        T = a.cwrap("on_return_pressed", null, []),
                        M = S => {
                            let p = S.target;
                            if (He() && p !== a.currentInput) return;
                            let I = p.value,
                                te = p.selectionStart ?? 0,
                                de = p.selectionEnd ?? 0,
                                ue = a.encoder.encode(I.substring(0, te)).length,
                                Pe = te == de ? ue : a.encoder.encode(I.substring(0, de)).length;
                            if (a.pendingBytes = a.encoder.encode(I), He()) {
                                let Ve = p.selectionDirection === "backward";
                                E(a.pendingBytes.length, Ve ? Pe : ue, Ve ? ue : Pe)
                            } else E(a.pendingBytes.length, ue, Pe)
                        };
                    if (U.addEventListener("input", M), U.addEventListener("click", M), G.addEventListener("input", M), G.addEventListener("click", M), G.addEventListener("keydown", S => {
                            S.key === "Enter" && (S.preventDefault(), T())
                        }), U.addEventListener("keydown", S => {
                            if (S.key !== "Enter") return;
                            !!a.currentInputMultiline || (S.preventDefault(), T())
                        }), Se !== null && (a.inputContainer = Se), a.textAreaElement = U, a.inputElement = G, He()) {
                        for (let p of [U, G]) p.addEventListener("selectionchange", M);
                        U.style.setProperty("overflow-y", "auto"), U.style.setProperty("scrollbar-width", "none");
                        let S = (p, I) => I.deltaY < 0 && p.scrollTop > 0 || I.deltaY > 0 && p.scrollTop + p.clientHeight < p.scrollHeight || I.deltaX < 0 && p.scrollLeft > 0 || I.deltaX > 0 && p.scrollLeft + p.clientWidth < p.scrollWidth;
                        Se?.addEventListener("wheel", p => {
                            let I = p.target;
                            (I instanceof HTMLTextAreaElement || I instanceof HTMLInputElement) && S(I, p) || (p.preventDefault(), a.canvas.dispatchEvent(new WheelEvent(p.type, p)))
                        }, {
                            passive: !1
                        })
                    }
                } else console.error('Could not find element with id "input-textarea" or "input-input"');
                document.addEventListener("fullscreenchange", () => {
                    a.notify_fullscreen_change(!!document.fullscreenElement)
                });

                function je() {
                    let E = `(resolution: ${window.devicePixelRatio}dppx)`;
                    window.matchMedia(E).addEventListener("change", function() {
                        console.log("pixel ratio change observed"), a.update_pixel_ratio(a.getEffectiveDevicePixelRatio()), je()
                    }, {
                        once: !0
                    })
                }
                if (je(), "virtualKeyboard" in navigator) {
                    let E = navigator.virtualKeyboard,
                        T = a.cwrap("update_virtual_keyboard_bounds", null, ["number", "number", "number", "number"]);
                    E.overlaysContent = !0, E.addEventListener("geometrychange", M => {
                        let {
                            left: S,
                            bottom: p,
                            width: I,
                            height: te
                        } = M.target.boundingRect, de = p - te;
                        T(S, de, I, te)
                    })
                }
            },
            print: (...g) => {
                console.log(g.join(" "))
            },
            canvas: (e.addEventListener("webglcontextlost", g => {
                alert("WebGL context lost. You will need to reload the page."), g.preventDefault()
            }, !1), e),
            setStatus: g => {
                var W;
                if ((W = a.setStatus).last ?? (W.last = {
                        time: Date.now(),
                        text: ""
                    }), g !== a.setStatus.last.text) {
                    var C = g.match(/([^(]+)\((\d+(\.\d+)?)\/(\d+)\)/),
                        L = Date.now();
                    if (!(C && L - a.setStatus.last.time < 30))
                        if (a.setStatus.last.time = L, a.setStatus.last.text = g, C) {
                            let Z = C[1].trim(),
                                $ = Number(C[2]),
                                ee = Number(C[4]);
                            _.setStatus(ee > 0 ? `${Z} ${Math.round($/ee*100)}%` : Z)
                        } else g ? _.setStatus(g) : _.clearStatus()
                }
            },
            totalDependencies: 0,
            monitorRunDependencies: g => {
                a.totalDependencies = Math.max(a.totalDependencies, g), a.setStatus(g ? "Preparing... (" + (a.totalDependencies - g) + "/" + a.totalDependencies + ")" : "All downloads complete.")
            },
            logReadFiles: !0,
            saveIxpSettings: ot
        };
        let Y = ["pointerdown", "keydown", "touchstart"],
            Q = () => {
                for (let g of Y) window.removeEventListener(g, Q, !0);
                try {
                    a.resume_audio()
                } catch {}
            };
        for (let g of Y) window.addEventListener(g, Q, {
            capture: !0,
            passive: !0
        });
        let ye = navigator.userAgentData?.mobile ?? /Mobi|Android/i.test(navigator.userAgent),
            u = parseFloat(new URLSearchParams(window.location.search).get("renderScale") || ""),
            x = Number.isFinite(u) && u > 0,
            O = x ? u : 1,
            R = x ? 1 / 0 : ye ? 1.31 : 1 / 0;
        a.getEffectiveDevicePixelRatio = () => Math.min(window.devicePixelRatio || 1, R) * O, a.isMobileDevice = () => ye;
        let B = !1;
        new ResizeObserver(() => {
            B = !0
        }).observe(e), a.applyPendingResize = () => {
            if (!B) return !1;
            B = !1;
            let g = a.getEffectiveDevicePixelRatio();
            return e.width = Math.round(e.clientWidth * g), e.height = Math.round(e.clientHeight * g), !0
        }, window.onerror = () => {
            _.showFailure("Roblox encountered a problem. Check the console and reload."), a.setStatus = g => {
                g && console.error("[post-exception status] " + g)
            }
        }, window.Module = a;
        let ve = await createWebClient(a),
            ae = performance.now();
        return console.log(`[WASM-TIMING] createWebClient resolved: +${(ae-A).toFixed(1)}ms total`), ve
    }
    window.__resolveGameExit = e => {
        console.log("[WasmPlayer] gameExit (no listener):", e)
    };
    var J = window;
    J.__downloadMicroProfile = (e, t, n) => {
        let r = new Blob([e], {
                type: n
            }),
            o = URL.createObjectURL(r),
            i = document.createElement("a");
        i.href = o, i.download = t, i.style.display = "none", document.body.appendChild(i), i.click(), i.remove(), setTimeout(() => URL.revokeObjectURL(o), 6e4)
    };
    J.startMicroProfile = () => {
        if (!window.Module?.start_microprofile_capture) {
            console.error("[MicroProfiler] engine not ready");
            return
        }
        window.Module.start_microprofile_capture(), console.log("[MicroProfiler] capture started")
    };
    J.stopMicroProfile = () => {
        if (!window.Module?.stop_microprofile_capture) {
            console.error("[MicroProfiler] engine not ready");
            return
        }
        window.Module.stop_microprofile_capture(), console.log("[MicroProfiler] capture stopped")
    };
    J.dumpMicroProfile = async (e = 5, t = 600) => {
        if (!window.Module?.dump_microprofile_html) {
            console.error("[MicroProfiler] engine not ready");
            return
        }
        let n = !1;
        e > 0 && (window.Module.start_microprofile_capture(), n = !0, console.log(`[MicroProfiler] capturing for ${e}s, then dumping...`), await new Promise(s => setTimeout(s, e * 1e3)));
        let r = performance.now(),
            o = window.Module.dump_microprofile_html(t),
            i = (performance.now() - r).toFixed(0);
        if (n && window.Module.stop_microprofile_capture(), !o || o.length === 0) {
            console.error("[MicroProfiler] empty dump \u2014 capture may not have been active");
            return
        }
        console.log(`[MicroProfiler] dumped ${(o.length/1024).toFixed(0)}KB in ${i}ms`), J.__lastMicroProfileHtml = o;
        let d = `MicroProfile_${new Date().toISOString().replace(/[:.]/g,"-")}.html`;
        J.__downloadMicroProfile?.(o, d, "text/html;charset=utf-8"), console.log(`[MicroProfiler] triggered download: ${d}
[MicroProfiler] desktop chrome://inspect alternative: copy(window.__lastMicroProfileHtml)`)
    };

    function pn(e) {
        let t = window,
            n, r = c => {
                let f = {
                    start: c
                };
                return e.queue_microprofile_capture_request(f) ? (e.onMicroProfileRecordingEnded = void 0, n = f, !0) : !1
            };
        t.mp_enable = () => r(!0), t.mp_disable = () => r(!1), t.mp_is_enabled = () => e.microprofile_is_enabled(), t.mp_groups_set = c => typeof c == "string" && e.queue_microprofile_capture_request({
            groups: c
        });
        let o = new Map,
            i = new Set,
            l, d = c => {
                if (i.has(c)) return;
                let f = o.get(c);
                return f || (f = {
                    chunks: new Map,
                    receivedBytes: 0
                }, o.set(c, f)), f
            },
            s = (c, f) => {
                if (f.filename === void 0 || f.mimeType === void 0 || f.expectedChunkCount === void 0 || f.chunks.size !== f.expectedChunkCount) return !0;
                let h = [];
                for (let y = 0; y < f.expectedChunkCount; ++y) {
                    let b = f.chunks.get(y);
                    if (!b) return !1;
                    h.push(b)
                }
                o.delete(c);
                try {
                    let y = new Blob(h, {
                            type: f.mimeType
                        }),
                        b = URL.createObjectURL(y),
                        v = document.createElement("a");
                    return v.href = b, v.download = f.filename, v.style.display = "none", document.body.appendChild(v), v.click(), v.remove(), setTimeout(() => URL.revokeObjectURL(b), 6e4), !0
                } catch (y) {
                    return console.error("[MicroProfiler] unable to download streamed capture", y), !1
                }
            };
        if (t.__beginMicroProfileStreamDownload = (c, f, h, y) => {
                let b = d(c);
                return !b || b.filename !== void 0 ? !1 : (b.filename = f, b.mimeType = h, y && b.expectedChunkCount === void 0 && (l = b), s(c, b))
            }, t.__appendMicroProfileStreamDownload = (c, f, h) => {
                let y = d(c);
                return y ? y.chunks.has(f) ? !1 : (y.chunks.set(f, h), y.receivedBytes += h.byteLength, s(c, y)) : !0
            }, t.__commitMicroProfileStreamDownload = (c, f) => {
                let h = d(c);
                return !h || h.expectedChunkCount !== void 0 ? !1 : (h.expectedChunkCount = f, l === h && (l = void 0), s(c, h))
            }, t.__cancelMicroProfileStreamDownload = c => {
                l === o.get(c) && (l = void 0), o.delete(c), i.add(c)
            }, e.onMicroProfileRecordingAutoEnabled = () => {
                e.onMicroProfileRecordingEnded = () => {
                    e.onMicroProfileRecordingEnded = void 0, e.queue_microprofile_capture_request({
                        start: !1
                    })
                }
            }, t.mp_recording_start = (c, f = !1) => c !== void 0 && (!Number.isSafeInteger(c) || c < 0 || c > 2147483647) ? (console.error("[MicroProfiler] maximum recording size must be a non-negative integer in MB"), !1) : window.Module?.start_microprofile_recording?.(c ?? -1, f) ? (console.log("[MicroProfiler] long recording start queued; it will download when stopped or when the size limit is reached"), !0) : (console.error("[MicroProfiler] unable to start recording; another dump may already be active or streaming may be disabled"), !1), t.mp_recording_stop = () => {
                if (window.Module?.stop_microprofile_recording?.()) return !0
            }, t.mp_recording_status = () => ({
                active: l !== void 0,
                receivedBytes: l?.receivedBytes ?? 0
            }), !e.microprofile_uses_xhtml()) {
            e.dump_microprofile = () => 0;
            return
        }
        let m = c => e.queue_microprofile_capture_request({
            frames: Math.max(0, c | 0)
        });
        e.dump_microprofile = c => m(c) ? 1 : 2;
        let w = () => new Promise((c, f) => {
            e.queue_microprofile_capture_request({
                enableIfNeeded: !0,
                resolve: c,
                reject: f
            }) || f(new Error("[MicroProfiler] unable to queue timed capture request"))
        });
        t.mp_dump = async (c = 5, f = 600) => {
            let h = c > 0,
                y = n,
                b = h && await w();
            try {
                h && (console.log(`[MicroProfiler] capturing for ${c}s, then dumping...`), await new Promise(v => setTimeout(v, c * 1e3))), m(f) ? console.log("[MicroProfiler] LibMP snapshot queued for download on the next frame flip") : console.error("[MicroProfiler] unable to queue LibMP snapshot")
            } finally {
                b && y === n && e.queue_microprofile_capture_request({
                    start: !1
                })
            }
        }
    }
    var hn = ["rbxPerfDeviceId.v1", "rbxDeviceProbe.v1", "rbxPerfSamples.v1"];

    function bn() {
        try {
            for (let e of hn) localStorage.removeItem(e)
        } catch {}
    }

    function wn(e) {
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
        let l = document.createElement("div");
        l.style.cssText = "display:flex;gap:8px";
        let d = document.createElement("button");
        d.textContent = "Reload", d.onclick = () => window.location.reload();
        let s = document.createElement("button");
        s.textContent = "Close tab", s.onclick = () => {
            window.close(), window.location.replace("about:blank")
        };
        for (let m of [d, s]) m.style.cssText = "padding:6px 14px;font:inherit;cursor:pointer";
        l.append(d, s), t.append(n, r, i, l), document.body.appendChild(t)
    }
    async function yn(e) {
        try {
            let t = await e.json();
            if (typeof t.id == "number" && Number.isSafeInteger(t.id) && t.id > 0) return t.id;
            console.warn("[Auth] /v1/users/authenticated response has no usable id")
        } catch (t) {
            console.warn("[Auth] Failed to read /v1/users/authenticated response:", t)
        }
    }
    async function xn(e) {
        let t = !1,
            n = new Promise(r => {
                window.__resolveGameExit = o => {
                    t || (t = !0, r(o))
                }
            });
        return await vt(e.canvas, e.robloxBaseUrl, e.websiteBaseUrl, e.authCookie, e.accountLocales, e.flags, e.enableProxy, e.placeId, e.assetIndex, e.channel, e.launchJson, e.launchQuery, e.authenticatedUserId), n
    }(async () => {
        let e = await nn();
        if (e.kind === "contended") {
            Zt();
            return
        }
        e.kind === "unavailable" ? console.warn("[WasmPlayer] Tab mutex unavailable; continuing without cross-tab coordination.") : console.log(`[WasmPlayer] Acquired tab mutex via ${e.mechanism}`);
        let t = performance.now(),
            n = 0;
        setInterval(() => {
            let u = performance.now(),
                x = (u - t).toFixed(1);
            t = u, console.log(`[MAIN] heartbeat #${++n} t=${u.toFixed(1)}ms delta=${x}ms`)
        }, 500), window.addEventListener("unhandledrejection", u => {
            let x = u.reason;
            if (console.error("[UNHANDLED-REJECTION]", x), x && x.stack && console.error("[UNHANDLED-REJECTION stack]", x.stack), x && typeof x == "object")
                for (let O of Object.getOwnPropertyNames(x)) console.error("  ." + O + " =", x[O]);
            window.Module?._web_client_record_browser_event?.(Ce.unhandledRejection)
        }), window.addEventListener("error", u => {
            console.error("[WINDOW-ERROR]", u.message, u.filename + ":" + u.lineno + ":" + u.colno), u.error && u.error.stack && console.error("[WINDOW-ERROR stack]", u.error.stack), window.Module?._web_client_record_browser_event?.(Ce.jsError)
        }), bn();
        let r = new URLSearchParams(window.location.search),
            o = window.location.hostname,
            i = o == "roblox.com" || o.endsWith(".roblox.com") || o.endsWith(".robloxlabs.com"),
            l = F[bt].websiteHost,
            d = k?.baseUrl ?? l,
            s = r.has("placeId") ? Number(r.get("placeId")) : void 0,
            m = s !== void 0 && Number.isSafeInteger(s) && s > 0 ? s : void 0,
            w = D.channel,
            c = Ze(bt, w).then(u => (k && Object.assign(u.applicationSettings, k.getFlagOverrides()), De() || (u.applicationSettings.FFlagHideCursorForNonMouseUsers = "False"), tt(u), u)),
            f;
        if (i && !m && (r.has("userId") && (await c, pt() && (f = Ue(window.location.search, m))), f?.userId === void 0)) {
            window.location.replace(`https://${l}`);
            return
        }
        let h = i ? void 0 : k?.apiProxy;
        _.prepare(m), _.setStatus(m ? "Preparing experience\u2026" : "Preparing Roblox\u2026"), m && _.loadExperience(m, {
            robloxBaseUrl: d,
            proxy: h
        }), window.__onDefaultLoadingScreenRemoved = () => _.dismissAfterRenderedFrame();
        var y = document.getElementById("canvas");
        console.log(window.devicePixelRatio), Be = xt(he.fileLocations["WebClient.wasm"]), Be.catch(u => {
            console.error("[wasm] engine load failed", u), _.showFailure("Failed to load Roblox. Please reload the page.")
        }), await (u => new Promise((x, O) => {
            let R = document.createElement("script");
            R.crossOrigin = "anonymous", R.src = u, R.onload = () => x(R), R.onerror = () => O(new Error(`Script load error for ${u}`)), document.head.appendChild(R)
        }))(ie("WebClient.js"));
        let v = "",
            z;
        if (i) try {
            let u = await fetch(`https://${l.replace(/^www\./,"users.")}/v1/users/authenticated`, {
                credentials: "include"
            });
            if (!u.ok) {
                console.log("[Auth] No active session, redirecting to login"), window.location.href = `https://${l}/login`;
                return
            }
            z = u
        } catch (u) {
            console.warn("[Auth] Auth check failed, proceeding anyway:", u)
        } else if (k) {
            if (k.authCookie == "" || k.isCookieFromPool()) {
                let x = await k.allocateCookieFromPool();
                if (!x && k.isCookieFromPool() && (console.log("[CookiePool] Lease expired, retrying allocation..."), k.setAuthCookie(""), x = await k.allocateCookieFromPool()), x) console.log(`[CookiePool] Lease active: ${x.username}`), k.setAuthCookie(x.cookie);
                else if (k.authCookie == "") {
                    console.log("[CookiePool] No cookie available, redirecting to settings"), window.location.href = window.location.href.replace("WebClient.html", "WasmSettings.html");
                    return
                }
            } else console.log("[CookiePool] Using user-supplied cookie (skipping pool)");
            v = k.authCookie
        } let se = h !== void 0,
            H = window.location.origin;
        (window.location + "").replace("/WebClient/WebClient.html", "");
        let be = sn(d, h),
            [X, K, A] = await Promise.all([c, fetch(ie("WebClient.fsindex.txt")).then(async u => {
                if (!u.ok) throw new Error(`WebClient.fsindex.txt: HTTP ${u.status}`);
                return new Uint8Array(await u.arrayBuffer())
            }), be]),
            a;
        z && Jt() && (a = await yn(z));
        let Y, Q, we = m !== void 0;
        if (pt() && (f ?? (f = Ue(window.location.search, m)), Y = f.launchJson, Q = window.location.search, f.userId !== void 0 && (we = !0)), X.applicationSettings.FFlagWasmPrefetchAllAssets === "true") {
            let u = gt(K),
                x = window.__prefetchedAssets = new Map;
            await new Promise(R => {
                let B = 0,
                    xe = 0,
                    ve = 0,
                    ae = () => {
                        for (; B < 20 && xe < u.length;) {
                            B++;
                            let g = u[xe++],
                                C = `${N}${g.path}`;
                            fetch(C).then(L => L.ok ? L.arrayBuffer() : null).then(L => {
                                L && x.set(g.path, L)
                            }).finally(() => {
                                B--, ++ve === u.length ? R() : ae()
                            })
                        }
                    };
                ae()
            }), console.log(`Prefetch completed: ${u.length} assets`)
        } else console.log("No prefetch: assets will be fetched on-demand");
        if (we) {
            let u = await xn({
                canvas: y,
                robloxBaseUrl: d,
                websiteBaseUrl: H,
                authCookie: v,
                accountLocales: A,
                flags: X,
                enableProxy: se,
                placeId: m,
                launchJson: Y,
                launchQuery: Q,
                assetIndex: K,
                channel: w,
                authenticatedUserId: a
            });
            window.opener && window.opener.postMessage({
                type: "gameExit",
                ...u
            }, "*"), u.reason === "leave" || u.reason === "native_exit" ? (ut(), _.dismiss(), setTimeout(() => {
                window.close(), window.location.replace("about:blank")
            }, 50)) : u.reason !== "join_failed" && wn(u)
        } else await vt(y, d, H, v, A, X, se, m, K, w), _.dismiss()
    })().catch(e => {
        e instanceof WebAssembly.RuntimeError && V(), console.error("[WasmPlayer] startup failed:", e), _.showFailure("Unable to start Roblox. Check the console and reload.")
    });
})();

;
! function() {
    try {
        var g = globalThis,
            s = new g.Error().stack;
        s && ((g._sentryDebugIds = g._sentryDebugIds || {})[s] = "64895d05-9042-58a5-8b28-f9023d9e8785")
    } catch (e) {}
}();
//# debugId=64895d05-9042-58a5-8b28-f9023d9e8785