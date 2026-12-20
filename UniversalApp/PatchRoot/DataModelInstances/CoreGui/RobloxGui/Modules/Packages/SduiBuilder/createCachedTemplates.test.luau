local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local CreateKeyedClientStorageModule = require(Parent.Data.createKeyedClientStorage)
local CreateCachedTemplatesModule = require(SduiBuilder.createCachedTemplates)
local TemplateLocaleModule = require(SduiBuilder.templateLocale)

local function template(Replaced)
	return { kind = { type = "view", value = { name = Replaced } } }
end

local function _(p1)
	return if p1 then p1.kind.value.name else nil
end

local function world()
	-- upvalues: Callback (copy), CreateKeyedClientStorageModule (copy), template (copy), CreateCachedTemplatesModule (copy)
	local CallbackResult = Callback()
	local Counts = { decodes = 0 }
	local List = {}
	local Reports = {}
	local Tbl = {}
	local LocaleId = "en-us"
	local KeyedClientStorageModule = CreateKeyedClientStorageModule(CallbackResult, "SduiTemplates/", 2592000000)
	local Writes = { done = 0, crashAt = 0 }
	local Options = {
		bundle = {
			bundleId = "bundle-2",
			mappings = {
				Flyout = {
					FlyoutBody = "flyout-body-v1",
					FlyoutRow = "flyout-row-v1"
				}
			},
			templates = {
				["flyout-body-v1"] = function()
					return { body = "pb:flyout-body-v1", compression = "none" }
				end,
				["flyout-row-v1"] = function()
					return { body = "pb:flyout-row-v1", compression = "none" }
				end,
				["broken-v1"] = function()
					return { body = "pb:broken", compression = "none" }
				end
			},
			literals = function()
				return { k1 = "Favorites (pinned)", k3 = "Help (pinned)" }
			end
		},
		disk = {
			get = function(Segment)
				-- upvalues: List (copy), KeyedClientStorageModule (copy)
				table.insert(List, `get {Segment}`)
				
				return KeyedClientStorageModule.get(Segment)
			end,
			set = function(Segment, p1)
				-- upvalues: List (copy), Writes (copy), KeyedClientStorageModule (copy)
				table.insert(List, `set {Segment}`)
				Writes.done += 1
				
				if Writes.done == Writes.crashAt then
					error("crash")
				end
				KeyedClientStorageModule.set(Segment, p1)
			end,
			remove = function(Segment)
				-- upvalues: List (copy), Writes (copy), KeyedClientStorageModule (copy)
				table.insert(List, `remove {Segment}`)
				Writes.done += 1
				
				if Writes.done == Writes.crashAt then
					error("crash")
				end
				KeyedClientStorageModule.remove(Segment)
			end,
			maxKeyLength = KeyedClientStorageModule.maxKeyLength,
			maxValueBytes = KeyedClientStorageModule.maxValueBytes
		},
		codec = {
			decodeBundled = function(p1)
				-- upvalues: Counts (copy), template (upval)
				Counts.decodes += 1
				
				if p1.body == "pb:broken" then
					error("bad body")
				end
				return (template((string.gsub(p1.body, "^pb:", ""))))
			end,
			encode = function(p1): string
				return "body:" .. p1.kind.value.name
			end,
			decode = function(Text: string)
				-- upvalues: Counts (copy), template (upval)
				Counts.decodes += 1
				
				if Text == "corrupt" then
					error("bad stored body")
				end
				return (template((string.gsub(Text, "^body:", ""))))
			end
		},
		localeId = function()
			-- upvalues: LocaleId (ref)
			return LocaleId
		end,
		defer = function(p1)
			-- upvalues: Tbl (copy)
			table.insert(Tbl, p1)
		end,
		report = function(p1, p2)
			-- upvalues: Reports (copy)
			table.insert(Reports, `{p1}: {p2}`)
		end
	}
	local self = setmetatable({}, {
		__index = function(_, Text: string)
			-- upvalues: KeyedClientStorageModule (copy)
			return (KeyedClientStorageModule.get((string.sub(Text, 15))))
		end,
		__newindex = function(_, Text: string, p1)
			-- upvalues: KeyedClientStorageModule (copy)
			local Segment = string.sub(Text, 15)
			
			if p1 == nil then
				KeyedClientStorageModule.remove(Segment)
				
				return
			else
				KeyedClientStorageModule.set(Segment, p1)
			end
		end
	})
	
	return {
		host = CallbackResult,
		counts = Counts,
		reports = Reports,
		stored = self,
		storedEntries = function()
			-- upvalues: CallbackResult (copy), self (copy)
			local t = {}
			
			for storageValue in CallbackResult.storageValues do
				local SelfEntry = self[storageValue]
				
				if SelfEntry ~= nil then
					t[storageValue] = SelfEntry
				end
			end
			return t
		end,
		seed = function(p1)
			-- upvalues: self (copy), Options (copy)
			local Bodies = p1.bodies or {}
			for body in Bodies do
				self[`SduiTemplates/t/{body}`] = `body:{body}`
			end
			local t = {}
			local Surfaces = p1.surfaces or {}
			for i, surface in Surfaces do
				for i1, value in surface do
					self[`SduiTemplates/m/{i}/{i1}`] = `{value[1]}\t{value[2]}\t{value[3] or "bundle-2"}`
					
					if Options.bundle.templates[value[2]] == nil then
						t[value[2]] = (t[value[2]] or 0) + 1
					end
				end
				self[`SduiTemplates/m/{i}/n`] = tostring(#surface)
			end
			for i2, value1 in t do
				self[`SduiTemplates/r/{i2}`] = tostring(value1)
			end
			local Literals = p1.literals or {}
			for i3, literal in Literals do
				for i4, value2 in literal do
					self[`SduiTemplates/l/{i3}/{i4}`] = value2
				end
			end
		end,
		writes = Writes,
		options = Options,
		take = function()
			-- upvalues: List (copy)
			local Copy = table.clone(List)
			table.clear(List)
			table.sort(Copy)
			
			return Copy
		end,
		setLocaleId = function(Value)
			-- upvalues: LocaleId (ref)
			LocaleId = Value
		end,
		step = function()
			-- upvalues: Tbl (copy)
			local Copy = table.clone(Tbl)
			table.clear(Tbl)
			
			for _, value in Copy do
				value()
			end
		end,
		flush = function()
			-- upvalues: Tbl (copy)
			while Tbl[1] ~= nil do
				local Copy = table.clone(Tbl)
				table.clear(Tbl)
				
				for _, value in Copy do
					value()
				end
			end
		end,
		pending = function(): number
			-- upvalues: Tbl (copy)
			return #Tbl
		end
	}, function()
		-- upvalues: CreateCachedTemplatesModule (upval), Options (copy)
		return CreateCachedTemplatesModule(Options)
	end
end

local _ = function(p2)
	return {
		surfaceKey = p2.surfaceKey or "Flyout",
		locale = p2.locale or "en_us",
		templates = p2.templates,
		mapping = p2.mapping,
		isCompleteMapping = p2.isCompleteMapping == true,
		literals = p2.literals
	}
end

DescribeFunction("createCachedTemplates", function()
	-- upvalues: ItFunction (copy), world (copy), ExpectFunction (copy), template (copy)
	ItFunction("R1 SHOULD serve an id from memory, then disk, then the bundle, each stored key read once", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({ bodies = { ["home-feed-v3"] = true } })
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local FlyoutBodyV1Template = WorldResultResult.getTemplate("flyout-body-v1")
		ExpectFunction(if FlyoutBodyV1Template then FlyoutBodyV1Template.kind.value.name else nil).toBe("flyout-body-v1")
		ExpectFunction(WorldResult.take()).toEqual({ "get t/flyout-body-v1" })
		local HomeFeedV3Template = WorldResultResult.getTemplate("home-feed-v3")
		ExpectFunction(if HomeFeedV3Template then HomeFeedV3Template.kind.value.name else nil).toBe("home-feed-v3")
		local HomeFeedV3Template1 = WorldResultResult.getTemplate("home-feed-v3")
		ExpectFunction(if HomeFeedV3Template1 then HomeFeedV3Template1.kind.value.name else nil).toBe("home-feed-v3")
		ExpectFunction(WorldResult.take()).toEqual({ "get t/home-feed-v3" })
		ExpectFunction(WorldResultResult.getTemplate("nowhere-v1")).toBeNil()
		ExpectFunction(WorldResultResult.getTemplate("nowhere-v1")).toBeNil()
		ExpectFunction(WorldResult.take()).toEqual({ "get t/nowhere-v1" })
	end)
	ItFunction("R2 SHOULD decode a body once, and report a body that fails to decode as missing without throwing", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		local WorldResultResult = WorldResult2()
		ExpectFunction(WorldResultResult.getTemplate("flyout-body-v1")).toBe((WorldResultResult.getTemplate("flyout-body-v1")))
		ExpectFunction(WorldResult.counts.decodes).toBe(1)
		ExpectFunction(WorldResultResult.getTemplate("broken-v1")).toBeNil()
		ExpectFunction(WorldResultResult.getTemplate("broken-v1")).toBeNil()
		ExpectFunction(WorldResult.counts.decodes).toBe(2)
		ExpectFunction(#WorldResult.reports).toBe(1)
	end)
	ItFunction("R3 SHOULD resolve each RCT to the newest source whose body resolves", function()
		-- upvalues: world (upval), ExpectFunction (upval), template (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["flyout-body-v2"] = true },
			surfaces = {
				Flyout = {
					{ "FlyoutBody", "flyout-body-v2" },
					{ "FlyoutRow", "flyout-row-v9" },
					{ "FlyoutBadge", "flyout-badge-v1" }
				}
			}
		})
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getMapping("Flyout")).toEqual({
			FlyoutBody = "flyout-body-v2",
			FlyoutRow = "flyout-row-v1"
		})
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = { ["flyout-body-v3"] = template("flyout-body-v3") },
			mapping = { FlyoutBody = "flyout-body-v3", FlyoutBadge = "badge-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		ExpectFunction(WorldResultResult.getMapping("Flyout")).toEqual({
			FlyoutBody = "flyout-body-v3",
			FlyoutRow = "flyout-row-v1"
		})
		ExpectFunction(WorldResultResult.getMapping("Unknown")).toEqual({})
	end)
	ItFunction("R4 SHOULD ignore a stored entry written over another bundle, and keep its bodies and literals", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["flyout-body-v0"] = true },
			surfaces = {
				Flyout = { { "FlyoutBody", "flyout-body-v0", "bundle-1" } }
			},
			literals = { en_us = { k1 = "Favorites (stored)" } }
		})
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local FlyoutBodyV0Template = WorldResultResult.getTemplate("flyout-body-v0")
		ExpectFunction(if FlyoutBodyV0Template then FlyoutBodyV0Template.kind.value.name else nil).toBe("flyout-body-v0")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBe("Favorites (stored)")
	end)
	ItFunction("R5 SHOULD read a translation live, stored, then bundled en_us (en_us sessions only), else nil", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			literals = {
				en_us = { k2 = "Stored" },
				de_de = { k2 = "Gespeichert" }
			}
		})
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBe("Favorites (pinned)")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k2" }, "Flyout")).toBe("Stored")
		local config = { literals = { k1 = "Live" } }
		WorldResultResult.applyLive({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBe("Live")
		WorldResult.setLocaleId("de-de")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k2" }, "Flyout")).toBe("Gespeichert")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k3" }, "Flyout")).toBeNil()
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "zz" }, "Flyout")).toBeNil()
		ExpectFunction(WorldResultResult.resolveTranslation({}, "Flyout")).toBeNil()
		ExpectFunction(#WorldResult.reports).toBe(0)
	end)
	ItFunction("SHOULD skip the bundled templates and literals when the session locale is not en_us", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.setLocaleId("ja-jp")
		local WorldResultResult = WorldResult2()
		ExpectFunction(WorldResultResult.getTemplate("flyout-body-v1")).toBeNil()
		ExpectFunction(WorldResultResult.getMapping("Flyout")).toEqual({})
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBeNil()
		ExpectFunction(WorldResult.counts.decodes).toBe(0)
	end)
	ItFunction("SHOULD store a bundled id's body fetched in a non-en_us session and serve it from storage next session", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.setLocaleId("ja-jp")
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			locale = "ja_jp",
			isCompleteMapping = true,
			templates = { ["flyout-body-v1"] = template("flyout-body-v1") },
			mapping = { FlyoutBody = "flyout-body-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/flyout-body-v1"]).toBe("body:flyout-body-v1")
		local WorldResultResult1 = WorldResult2()
		WorldResultResult1.setUser("1")
		ExpectFunction(WorldResultResult1.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local FlyoutBodyV1Template = WorldResultResult1.getTemplate("flyout-body-v1")
		ExpectFunction(if FlyoutBodyV1Template then FlyoutBodyV1Template.kind.value.name else nil).toBe("flyout-body-v1")
	end)
	ItFunction("R11 SHOULD count a bundled id's references the same in every locale, so another locale's release matches", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.setLocaleId("ja-jp")
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			locale = "ja_jp",
			isCompleteMapping = true,
			templates = { ["flyout-body-v1"] = template("flyout-body-v1") },
			mapping = { FlyoutBody = "flyout-body-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/r/flyout-body-v1"]).toBe("1")
		WorldResult.setLocaleId("en-us")
		local WorldResultResult1 = WorldResult2()
		WorldResultResult1.setUser("1")
		local ApplyLiveFunction1: (any) -> () = WorldResultResult1.applyLive
		local config1 = {
			isCompleteMapping = true,
			templates = { ["flyout-row-v1"] = template("flyout-row-v1") },
			mapping = { FlyoutRow = "flyout-row-v1" }
		}
		ApplyLiveFunction1({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/flyout-body-v1"]).toBeNil()
		ExpectFunction(WorldResult.stored["SduiTemplates/r/flyout-body-v1"]).toBeNil()
	end)
	ItFunction("R13 SHOULD follow a locale change mid-session: no bundle outside en_us, the bundle back in en_us", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		local WorldResultResult = WorldResult2()
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local FlyoutBodyV1Template = WorldResultResult.getTemplate("flyout-body-v1")
		ExpectFunction(if FlyoutBodyV1Template then FlyoutBodyV1Template.kind.value.name else nil).toBe("flyout-body-v1")
		WorldResult.setLocaleId("de-de")
		ExpectFunction(WorldResultResult.getMapping("Flyout")).toEqual({})
		ExpectFunction(WorldResultResult.getTemplate("flyout-body-v1")).toBeNil()
		WorldResult.setLocaleId("en-us")
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local FlyoutBodyV1Template1 = WorldResultResult.getTemplate("flyout-body-v1")
		ExpectFunction(if FlyoutBodyV1Template1 then FlyoutBodyV1Template1.kind.value.name else nil).toBe("flyout-body-v1")
	end)
	ItFunction("R6 SHOULD let a live response win at once, replace on a complete mapping and save once per frame", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local FlyoutBodyV1Template = WorldResultResult.getTemplate("flyout-body-v1")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			isCompleteMapping = true,
			templates = { ["flyout-body-v2"] = template("flyout-body-v2") },
			mapping = { FlyoutBody = "flyout-body-v2" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		local ApplyLiveFunction1: (any) -> () = WorldResultResult.applyLive
		local config1 = {
			isCompleteMapping = true,
			templates = { ["flyout-row-v2"] = template("flyout-row-v2") },
			mapping = { FlyoutRow = "flyout-row-v2" }
		}
		ApplyLiveFunction1({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		ExpectFunction(WorldResultResult.getMapping("Flyout")).toEqual({
			FlyoutBody = "flyout-body-v1",
			FlyoutRow = "flyout-row-v2"
		})
		ExpectFunction(if FlyoutBodyV1Template then FlyoutBodyV1Template.kind.value.name else nil).toBe("flyout-body-v1")
		ExpectFunction(WorldResult.pending()).toBe(1)
		WorldResult.take()
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({
			"get r/flyout-row-v2", "get t/flyout-row-v2", "set m/Flyout/1",
			"set m/Flyout/n", "set r/flyout-row-v2", "set t/flyout-row-v2"
		})
	end)
	ItFunction("SHOULD replace a shown template or text at once, name every surface showing it, and write it to disk", function()
		-- upvalues: world (upval), ExpectFunction (upval), template (upval)
		local WorldResult, WorldResult2 = world()
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBe("Favorites (pinned)")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Drawer")).toBe("Favorites (pinned)")
		local config = {
			surfaceKey = "Home",
			literals = { k1 = "Favorites (pinned)" }
		}
		ExpectFunction(WorldResultResult.applyLive({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})).toEqual({})
		local ApplyLiveFunction = WorldResultResult.applyLive
		local config1 = {
			isCompleteMapping = true,
			templates = { ["flyout-body-v2"] = template("flyout-body-v2") },
			mapping = {
				FlyoutBody = "flyout-body-v2",
				FlyoutRow = "flyout-row-v1"
			},
			literals = { k1 = "Favorites (live)" }
		}
		ExpectFunction((ApplyLiveFunction({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		}))).toEqual({ Flyout = true, Drawer = true })
		local Template = WorldResultResult.getTemplate(WorldResultResult.getMapping("Flyout").FlyoutBody)
		ExpectFunction(if Template then Template.kind.value.name else nil).toBe("flyout-body-v2")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Drawer")).toBe("Favorites (live)")
		local config2 = {
			surfaceKey = "Drawer",
			literals = { k1 = "Favorites (newer)" }
		}
		ExpectFunction(WorldResultResult.applyLive({
			surfaceKey = config2.surfaceKey or "Flyout",
			locale = config2.locale or "en_us",
			templates = config2.templates,
			mapping = config2.mapping,
			isCompleteMapping = config2.isCompleteMapping == true,
			literals = config2.literals
		})).toEqual({ Flyout = true, Drawer = true })
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/flyout-body-v2"]).toBe("body:flyout-body-v2")
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/1"] or WorldResult.stored["SduiTemplates/m/Flyout/2"]).toBeDefined()
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/k1"]).toBe("Favorites (newer)")
	end)
	ItFunction("R7 SHOULD write only what changed, each alone, one write per resumption, and reuse a dropped RCT's slot", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["flyout-body-v2"] = true },
			surfaces = {
				Flyout = {
					{ "FlyoutBody", "flyout-body-v2" },
					{ "FlyoutRow", "flyout-row-v1" }
				}
			},
			literals = { en_us = { k1 = "Favorites" } }
		})
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		WorldResult.take()
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = {
				["flyout-body-v3"] = template("flyout-body-v3"),
				["new-v1"] = template("new-v1")
			},
			mapping = {
				FlyoutBody = "flyout-body-v3",
				FlyoutRow = "flyout-row-v1",
				FlyoutNew = "new-v1"
			},
			literals = { k1 = "Favorites", k2 = "Help" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.step()
		local Count = 0
		
		for _, value in WorldResult.take() do
			if string.sub(value, 1, 4) ~= "get " then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		WorldResult.step()
		ExpectFunction(#WorldResult.take()).toBe(1)
		WorldResult.flush()
		WorldResult.take()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/flyout-body-v2"] or "").toBe("")
		ExpectFunction(WorldResult.stored["SduiTemplates/r/flyout-body-v2"] or "").toBe("")
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/1"]).toBe("FlyoutBody\tflyout-body-v3\tbundle-2")
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/3"]).toBe("FlyoutNew\tnew-v1\tbundle-2")
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/n"]).toBe("3")
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/k2"]).toBe("Help")
		local config1 = {
			isCompleteMapping = true,
			mapping = {
				FlyoutBody = "flyout-body-v3",
				FlyoutRow = "flyout-row-v1"
			}
		}
		WorldResultResult.applyLive({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({
			"remove m/Flyout/3",
			"remove r/new-v1",
			"remove t/new-v1"
		})
		local ApplyLiveFunction1: (any) -> () = WorldResultResult.applyLive
		local config2 = {
			templates = { ["badge-v1"] = template("badge-v1") },
			mapping = { FlyoutBadge = "badge-v1" }
		}
		ApplyLiveFunction1({
			surfaceKey = config2.surfaceKey or "Flyout",
			locale = config2.locale or "en_us",
			templates = config2.templates,
			mapping = config2.mapping,
			isCompleteMapping = config2.isCompleteMapping == true,
			literals = config2.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({
			"get r/badge-v1",
			"get t/badge-v1",
			"set m/Flyout/3",
			"set r/badge-v1",
			"set t/badge-v1"
		})
	end)
	ItFunction("R8 SHOULD report a stored read or write that throws once, turn storage off and never throw", function()
		-- upvalues: world (upval), ExpectFunction (upval), template (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.host.set.storageReadRefusal("corrupt")
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getTemplate("home-feed-v3")).toBeNil()
		ExpectFunction(WorldResultResult.getTemplate("other-v1")).toBeNil()
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local t = {}
		WorldResultResult.applyLive({
			surfaceKey = t.surfaceKey or "Flyout",
			locale = t.locale or "en_us",
			templates = t.templates,
			mapping = t.mapping,
			isCompleteMapping = t.isCompleteMapping == true,
			literals = t.literals
		})
		WorldResult.flush()
		ExpectFunction(#WorldResult.reports).toBe(1)
		local WorldResult1, WorldResult2_1 = world()
		WorldResult1.host.set.storageRefusal("disk full")
		local WorldResultResult1 = WorldResult2_1()
		WorldResultResult1.setUser("1")
		local config = {
			templates = { ["flyout-body-v2"] = template("flyout-body-v2") },
			mapping = { FlyoutBody = "flyout-body-v2" }
		}
		local config1 = {
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		}
		WorldResultResult1.applyLive(config1)
		WorldResult1.flush()
		WorldResultResult1.applyLive(config1)
		ExpectFunction(WorldResult1.pending()).toBe(0)
		ExpectFunction(#WorldResult1.reports).toBe(1)
		WorldResult1.host.takeReportedErrors()
	end)
	ItFunction("R9 SHOULD keep stored keys per user: nothing while signed out, and nothing staged for one user written after a change", function()
		-- upvalues: world (upval), ExpectFunction (upval), template (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["flyout-body-v2"] = true },
			surfaces = { Flyout = { { "FlyoutBody", "flyout-body-v2" } } }
		})
		local WorldResultResult = WorldResult2()
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = { ["flyout-row-v2"] = template("flyout-row-v2") },
			mapping = { FlyoutRow = "flyout-row-v2" },
			literals = { k9 = "Signed out" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		ExpectFunction(WorldResult.pending()).toBe(0)
		ExpectFunction(WorldResult.take()).toEqual({})
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v2")
		ExpectFunction(WorldResult.pending()).toBe(0)
		local ApplyLiveFunction1: (any) -> () = WorldResultResult.applyLive
		local config1 = {
			templates = { ["flyout-body-v3"] = template("flyout-body-v3") },
			mapping = { FlyoutBody = "flyout-body-v3" }
		}
		ApplyLiveFunction1({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		WorldResultResult.setUser("2")
		WorldResult.take()
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({})
		ExpectFunction(WorldResult.stored["SduiTemplates/t/flyout-body-v3"]).toBeNil()
		WorldResultResult.getMapping("Flyout")
		ExpectFunction(WorldResult.take()).toEqual({ "get m/Flyout/1", "get m/Flyout/n" })
	end)
	ItFunction("R10 SHOULD touch only the entry's own key for one template, mapping entry or literal, whatever else is stored", function()
		-- upvalues: world (upval), ExpectFunction (upval), template (upval)
		local WorldResult, WorldResult2 = world()
		local Home = {}
		local Bodies = { ["flyout-body-v2"] = true }
		local En_us = {}
		
		for i = 1, 20 do
			table.insert(Home, { `HomeRow{i}`, `home-row-{i}` })
			Bodies[`home-row-{i}`] = true
			En_us[`k{i}`] = `Text {i}`
		end
		WorldResult.seed({
			bodies = Bodies,
			surfaces = {
				Home = Home,
				Flyout = { { "FlyoutBody", "flyout-body-v2" } }
			},
			literals = { en_us = En_us }
		})
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getTemplate("home-row-7")
		ExpectFunction(WorldResult.take()).toEqual({ "get t/home-row-7" })
		WorldResultResult.resolveTranslation({ map_key = "k7" }, "Home")
		ExpectFunction(WorldResult.take()).toEqual({ "get l/en_us/k7" })
		WorldResultResult.getMapping("Flyout")
		ExpectFunction(WorldResult.take()).toEqual({
			"get m/Flyout/1",
			"get m/Flyout/n",
			"get t/flyout-body-v2"
		})
		local HomeMapping = WorldResultResult.getMapping("Home")
		WorldResult.take()
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = { ["flyout-body-v3"] = template("flyout-body-v3") },
			mapping = { FlyoutBody = "flyout-body-v3" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({
			"get r/flyout-body-v2", "get r/flyout-body-v3", "get t/flyout-body-v3",
			"remove r/flyout-body-v2", "remove t/flyout-body-v2", "set m/Flyout/1",
			"set r/flyout-body-v3", "set t/flyout-body-v3"
		})
		ExpectFunction(WorldResultResult.getMapping("Home")).toBe(HomeMapping)
	end)
	ItFunction("R11 SHOULD keep a body another surface still names, remove it at its last reference, and never strand an entry on a crash", function()
		-- upvalues: template (upval), world (upval), ExpectFunction (upval)
		local config = {
			bodies = { ["shared-v1"] = true },
			surfaces = {
				SurfaceA = { { "Body", "shared-v1" } },
				SurfaceB = { { "Body", "shared-v1" } }
			}
		}
		
		local function replace(p2, SurfaceKey, Body)
			-- upvalues: template (upval)
			p2.getMapping(SurfaceKey)
			local ApplyLiveFunction: (any) -> () = p2.applyLive
			local config = {
				surfaceKey = SurfaceKey,
				templates = { [Body] = template(Body) },
				mapping = { Body = Body }
			}
			ApplyLiveFunction({
				surfaceKey = config.surfaceKey or "Flyout",
				locale = config.locale or "en_us",
				templates = config.templates,
				mapping = config.mapping,
				isCompleteMapping = config.isCompleteMapping == true,
				literals = config.literals
			})
		end
		
		local WorldResult, WorldResult2 = world()
		WorldResult.seed(config)
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		replace(WorldResultResult, "SurfaceA", "a-v2")
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/shared-v1"]).toBe("body:shared-v1")
		ExpectFunction(WorldResult.stored["SduiTemplates/r/shared-v1"]).toBe("1")
		local WorldResultResult1 = WorldResult2()
		WorldResultResult1.setUser("1")
		ExpectFunction(WorldResultResult1.getMapping("SurfaceB").Body).toBe("shared-v1")
		local SharedV1Template = WorldResultResult1.getTemplate("shared-v1")
		ExpectFunction(if SharedV1Template then SharedV1Template.kind.value.name else nil).toBe("shared-v1")
		replace(WorldResultResult1, "SurfaceB", "b-v2")
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/shared-v1"] or "").toBe("")
		ExpectFunction(WorldResult.stored["SduiTemplates/r/shared-v1"] or "").toBe("")
		local Done = WorldResult.writes.done
		ExpectFunction(Done > 6).toBe(true)
		
		for i = 1, Done do
			local WorldResult1, WorldResult2_1 = world()
			WorldResult1.seed(config)
			WorldResult1.writes.crashAt = i
			local WorldResultResult2 = WorldResult2_1()
			WorldResultResult2.setUser("1")
			replace(WorldResultResult2, "SurfaceA", "a-v2")
			WorldResult1.flush()
			WorldResult1.writes.crashAt = 0
			local WorldResultResult3 = WorldResult2_1()
			WorldResultResult3.setUser("1")
			replace(WorldResultResult3, "SurfaceB", "b-v2")
			WorldResult1.flush()
			
			for i1, value in WorldResult1.storedEntries() do
				if string.match(i1, "^SduiTemplates/m/[^/]+/%d+$") and value ~= "" then
					local StoredEntry = WorldResult1.stored[`SduiTemplates/t/{string.split(value, "\t")[2]}`]
					ExpectFunction(StoredEntry ~= nil and StoredEntry ~= "").toBe(true)
				end
			end
		end
	end)
	ItFunction("R12 SHOULD renew a read key under half its lifetime left after the frame, a body with its count, and nothing else", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["x-v1"] = true },
			surfaces = { Flyout = { { "FlyoutBody", "x-v1" } } },
			literals = { en_us = { k2 = "Stored" } }
		})
		WorldResult.host.setWallTimeMillis(1209600000)
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		WorldResultResult.resolveTranslation({ map_key = "k2" }, "Flyout")
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({
			"get l/en_us/k2",
			"get m/Flyout/1",
			"get m/Flyout/n",
			"get t/x-v1"
		})
		WorldResult.host.setWallTimeMillis(1382400000)
		local WorldResultResult1 = WorldResult2()
		WorldResultResult1.setUser("1")
		WorldResultResult1.getMapping("Flyout")
		WorldResultResult1.resolveTranslation({ map_key = "k2" }, "Flyout")
		ExpectFunction(WorldResult.take()).toEqual({
			"get l/en_us/k2",
			"get m/Flyout/1",
			"get m/Flyout/n",
			"get t/x-v1"
		})
		ExpectFunction(WorldResult.pending()).toBe(1)
		WorldResult.step()
		local TakeResult = WorldResult.take()
		local Count = 0
		
		for _, value in TakeResult do
			if string.sub(value, 1, 4) == "set " then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		WorldResult.flush()
		table.move(WorldResult.take(), 1, 99, #TakeResult + 1, TakeResult)
		table.sort(TakeResult)
		ExpectFunction(TakeResult).toEqual({
			"get r/x-v1", "set l/en_us/k2", "set m/Flyout/1", "set m/Flyout/n",
			"set r/x-v1", "set t/x-v1"
		})
		
		for _, value1 in {
			"t/x-v1",
			"r/x-v1",
			"m/Flyout/n",
			"m/Flyout/1",
			"l/en_us/k2"
		} do
			ExpectFunction(WorldResult.host.storageExpiries["SduiTemplates/" .. value1]).toBe(3974400000)
		end
		ExpectFunction(WorldResult.stored["SduiTemplates/t/x-v1"]).toBe("body:x-v1")
		ExpectFunction(WorldResult.stored["SduiTemplates/r/x-v1"]).toBe("1")
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/k2"]).toBe("Stored")
		local WorldResultResult2 = WorldResult2()
		WorldResultResult2.setUser("1")
		WorldResultResult2.getMapping("Flyout")
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({ "get m/Flyout/1", "get m/Flyout/n", "get t/x-v1" })
	end)
	ItFunction("R12 SHOULD never renew a key the same frame's save removes", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["x-v1"] = true },
			surfaces = { Flyout = { { "FlyoutBody", "x-v1" } } }
		})
		WorldResult.host.setWallTimeMillis(1382400000)
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			isCompleteMapping = true,
			templates = { ["y-v1"] = template("y-v1") },
			mapping = { FlyoutBody = "y-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResultResult.getMapping("Flyout")
		WorldResultResult.getTemplate("x-v1")
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/x-v1"]).toBeNil()
		ExpectFunction(WorldResult.stored["SduiTemplates/r/x-v1"]).toBeNil()
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/1"]).toBe("FlyoutBody\ty-v1\tbundle-2")
	end)
	ItFunction("R12 SHOULD not renew a stored body that failed to decode, nor its count", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.stored["SduiTemplates/t/bad-v1"] = "corrupt"
		WorldResult.stored["SduiTemplates/r/bad-v1"] = "1"
		WorldResult.host.setWallTimeMillis(1382400000)
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getTemplate("bad-v1")).toBeNil()
		WorldResult.take()
		WorldResult.flush()
		
		for _, value in WorldResult.take() do
			ExpectFunction(value).never.toBe("set t/bad-v1")
			ExpectFunction(value).never.toBe("set r/bad-v1")
		end
	end)
	ItFunction("R12 SHOULD drop queued renewals on a user change", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["x-v1"] = true },
			surfaces = { Flyout = { { "FlyoutBody", "x-v1" } } }
		})
		WorldResult.host.setWallTimeMillis(1382400000)
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		WorldResultResult.setUser("2")
		WorldResult.take()
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({})
		local config = { literals = { k5 = "Mine" } }
		WorldResultResult.applyLive({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.take()).toEqual({ "get l/en_us/k5", "set l/en_us/k5" })
	end)
end)
DescribeFunction("createCachedTemplates stored-key edge cases", function()
	-- upvalues: ItFunction (copy), world (copy), ExpectFunction (copy), template (copy)
	ItFunction("SHOULD treat an empty string read from storage as absent (the engine's answer for a missing key)", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.host.storageValues["SduiTemplates/t/home-feed-v3"] = ""
		WorldResult.host.storageValues["SduiTemplates/l/en_us/k1"] = ""
		WorldResult.stored["SduiTemplates/m/Flyout/1"] = "FlyoutRow\thome-feed-v3\tbundle-2"
		WorldResult.stored["SduiTemplates/m/Flyout/n"] = "1"
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getTemplate("home-feed-v3")).toBeNil()
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutRow).toBe("flyout-row-v1")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBe("Favorites (pinned)")
	end)
	ItFunction("SHOULD not advertise a bundled id whose loader fails or whose body does not decode", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.options.bundle.mappings.Flyout.FlyoutBroken = "broken-v1"
		WorldResult.options.bundle.mappings.Flyout.FlyoutThrows = "throws-v1"
		
		WorldResult.options.bundle.templates["throws-v1"] = function()
			error("loader failed")
		end
		
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local FlyoutMapping = WorldResultResult.getMapping("Flyout")
		ExpectFunction(FlyoutMapping.FlyoutBody).toBe("flyout-body-v1")
		ExpectFunction(FlyoutMapping.FlyoutBroken).toBeNil()
		ExpectFunction(FlyoutMapping.FlyoutThrows).toBeNil()
		ExpectFunction(#WorldResult.reports).toBe(2)
		WorldResultResult.getMapping("Flyout")
		ExpectFunction(#WorldResult.reports).toBe(2)
	end)
	ItFunction("SHOULD keep a slot freed and reused in one save", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		for i = 1, 8 do
			local WorldResult, WorldResult2 = world()
			local Text: string = `New{i}`
			WorldResult.seed({
				bodies = { ["old-v1"] = true },
				surfaces = { Flyout = { { `Old{i}`, "old-v1" } } }
			})
			local WorldResultResult = WorldResult2()
			WorldResultResult.setUser("1")
			WorldResultResult.getMapping("Flyout")
			local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
			local config = {
				isCompleteMapping = true,
				templates = { ["new-v1"] = template("new-v1") },
				mapping = { [Text] = "new-v1" }
			}
			ApplyLiveFunction({
				surfaceKey = config.surfaceKey or "Flyout",
				locale = config.locale or "en_us",
				templates = config.templates,
				mapping = config.mapping,
				isCompleteMapping = config.isCompleteMapping == true,
				literals = config.literals
			})
			WorldResult.flush()
			local Flag = false
			
			for i1, value in WorldResult.storedEntries() do
				if string.match(i1, "^SduiTemplates/m/Flyout/%d+$") and value == `{Text}\tnew-v1\tbundle-2` then
					Flag = true
				end
			end
			ExpectFunction(Flag).toBe(true)
			ExpectFunction(WorldResult.stored["SduiTemplates/r/new-v1"]).toBe("1")
		end
	end)
	ItFunction("SHOULD not advertise a corrupt stored body and fall back to the bundled id for that RCT", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.stored["SduiTemplates/t/bad-v1"] = "corrupt"
		WorldResult.stored["SduiTemplates/m/Flyout/1"] = "FlyoutBody\tbad-v1\tbundle-2"
		WorldResult.stored["SduiTemplates/m/Flyout/n"] = "1"
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
	end)
	ItFunction("SHOULD write back an evicted body whether its mapping is unchanged or a new entry names it", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["a-v1"] = true },
			surfaces = { Flyout = { { "Xray", "a-v1" } } }
		})
		WorldResult.stored["SduiTemplates/t/a-v1"] = nil
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = { ["a-v1"] = template("a-v1") },
			mapping = { Xray = "a-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/a-v1"]).toBe("body:a-v1")
		ExpectFunction(WorldResult.stored["SduiTemplates/r/a-v1"]).toBe("1")
		local WorldResult1, WorldResult2_1 = world()
		WorldResult1.seed({
			bodies = { ["a-v1"] = true },
			surfaces = { Flyout = { { "Xray", "a-v1" } } }
		})
		WorldResult1.stored["SduiTemplates/t/a-v1"] = nil
		local WorldResultResult1 = WorldResult2_1()
		WorldResultResult1.setUser("1")
		local ApplyLiveFunction1: (any) -> () = WorldResultResult1.applyLive
		local config1 = {
			surfaceKey = "Other",
			templates = { ["a-v1"] = template("a-v1") },
			mapping = { Yankee = "a-v1" }
		}
		ApplyLiveFunction1({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		WorldResult1.flush()
		ExpectFunction(WorldResult1.stored["SduiTemplates/t/a-v1"]).toBe("body:a-v1")
		ExpectFunction(WorldResult1.stored["SduiTemplates/r/a-v1"]).toBe("2")
	end)
	ItFunction("SHOULD never leave fewer references than entries naming a body when one save repoints A and adds B", function()
		-- upvalues: template (upval), world (upval), ExpectFunction (upval)
		local config = {
			bodies = { ["shared-v1"] = true },
			surfaces = { SurfaceA = { { "Body", "shared-v1" } } }
		}
		
		local function run(p2, Callback)
			-- upvalues: template (upval)
			local CallbackResult = Callback()
			CallbackResult.setUser("1")
			CallbackResult.getMapping("SurfaceA")
			CallbackResult.getMapping("SurfaceB")
			local ApplyLiveFunction: (any) -> () = CallbackResult.applyLive
			local config = {
				surfaceKey = "SurfaceA",
				templates = { ["a-v2"] = template("a-v2") },
				mapping = { Body = "a-v2" }
			}
			ApplyLiveFunction({
				surfaceKey = config.surfaceKey or "Flyout",
				locale = config.locale or "en_us",
				templates = config.templates,
				mapping = config.mapping,
				isCompleteMapping = config.isCompleteMapping == true,
				literals = config.literals
			})
			local ApplyLiveFunction1: (any) -> () = CallbackResult.applyLive
			local config1 = {
				surfaceKey = "SurfaceB",
				templates = { ["shared-v1"] = template("shared-v1") },
				mapping = { Body = "shared-v1" }
			}
			ApplyLiveFunction1({
				surfaceKey = config1.surfaceKey or "Flyout",
				locale = config1.locale or "en_us",
				templates = config1.templates,
				mapping = config1.mapping,
				isCompleteMapping = config1.isCompleteMapping == true,
				literals = config1.literals
			})
			p2.flush()
		end
		
		local WorldResult, WorldResult2 = world()
		WorldResult.seed(config)
		run(WorldResult, WorldResult2)
		local Done = WorldResult.writes.done
		ExpectFunction(Done > 4).toBe(true)
		
		for i = 1, Done do
			local WorldResult1, WorldResult2_1 = world()
			WorldResult1.seed(config)
			WorldResult1.writes.crashAt = i
			run(WorldResult1, WorldResult2_1)
			local Count = 0
			
			for i1, value in WorldResult1.storedEntries() do
				if string.match(i1, "^SduiTemplates/m/[^/]+/%d+$") and string.split(value, "\t")[2] == "shared-v1" then
					Count += 1
				end
			end
			ExpectFunction(Count <= (tonumber(WorldResult1.stored["SduiTemplates/r/shared-v1"]) or 0)).toBe(true)
			ExpectFunction(WorldResult1.stored["SduiTemplates/t/shared-v1"]).toBe("body:shared-v1")
		end
	end)
	ItFunction("SHOULD forget misses when the user changes", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({ bodies = { ["home-feed-v3"] = true } })
		local WorldResultResult = WorldResult2()
		ExpectFunction(WorldResultResult.getTemplate("home-feed-v3")).toBeNil()
		WorldResultResult.setUser("1")
		local HomeFeedV3Template = WorldResultResult.getTemplate("home-feed-v3")
		ExpectFunction(if HomeFeedV3Template then HomeFeedV3Template.kind.value.name else nil).toBe("home-feed-v3")
	end)
	ItFunction("SHOULD rebuild a surface whose translation missed when the key first arrives", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local _, WorldResult2 = world()
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k9" }, "Drawer")).toBeNil()
		local config = { surfaceKey = "Home", literals = { k9 = "Now" } }
		ExpectFunction(WorldResultResult.applyLive({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})).toEqual({ Drawer = true })
	end)
	ItFunction("SHOULD never remove a body whose reference count key was evicted", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["shared-v1"] = true },
			surfaces = {
				SurfaceA = { { "Body", "shared-v1" } },
				SurfaceB = { { "Body", "shared-v1" } }
			}
		})
		WorldResult.stored["SduiTemplates/r/shared-v1"] = nil
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("SurfaceA")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			surfaceKey = "SurfaceA",
			templates = { ["a-v2"] = template("a-v2") },
			mapping = { Body = "a-v2" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/shared-v1"]).toBe("body:shared-v1")
	end)
	ItFunction("SHOULD keep existing slots when the slot count key was evicted", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["a-v1"] = true },
			surfaces = { Flyout = { { "Xray", "a-v1" } } }
		})
		WorldResult.stored["SduiTemplates/m/Flyout/n"] = nil
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = { ["y-v1"] = template("y-v1") },
			mapping = { Yankee = "y-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/1"]).toBe("Xray\ta-v1\tbundle-2")
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/2"]).toBe("Yankee\ty-v1\tbundle-2")
		ExpectFunction(WorldResult.stored["SduiTemplates/m/Flyout/n"]).toBe("2")
	end)
	ItFunction("SHOULD name a surface for rebuild when a body that was missing at its first read arrives from another surface", function()
		-- upvalues: world (upval), ExpectFunction (upval), template (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.stored["SduiTemplates/m/Flyout/1"] = "FlyoutBody\tgone-v1\tbundle-2"
		WorldResult.stored["SduiTemplates/m/Flyout/n"] = "1"
		WorldResult.stored["SduiTemplates/r/gone-v1"] = "1"
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("flyout-body-v1")
		local ApplyLiveFunction = WorldResultResult.applyLive
		local config = {
			surfaceKey = "Other",
			templates = { ["gone-v1"] = template("gone-v1") },
			mapping = { Yankee = "gone-v1" }
		}
		ExpectFunction((ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		}))).toEqual({ Flyout = true })
		ExpectFunction(WorldResultResult.getMapping("Flyout").FlyoutBody).toBe("gone-v1")
	end)
	ItFunction("SHOULD not remove a body another surface names when both its keys were evicted and a live copy repairs it", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["shared-v1"] = true },
			surfaces = {
				SurfaceA = { { "Body", "shared-v1" } },
				SurfaceB = { { "Body", "shared-v1" } }
			}
		})
		WorldResult.stored["SduiTemplates/t/shared-v1"] = nil
		WorldResult.stored["SduiTemplates/r/shared-v1"] = nil
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("SurfaceA")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			surfaceKey = "SurfaceA",
			templates = { ["shared-v1"] = template("shared-v1") },
			mapping = { Body = "shared-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		local ApplyLiveFunction1: (any) -> () = WorldResultResult.applyLive
		local config1 = {
			surfaceKey = "SurfaceA",
			templates = { ["a-v2"] = template("a-v2") },
			mapping = { Body = "a-v2" }
		}
		ApplyLiveFunction1({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/shared-v1"]).toBe("body:shared-v1")
	end)
	ItFunction("SHOULD not remove a body a loaded surface names when both its keys were evicted and a new entry repairs it", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["shared-v1"] = true },
			surfaces = { SurfaceA = { { "Body", "shared-v1" } } }
		})
		WorldResult.stored["SduiTemplates/t/shared-v1"] = nil
		WorldResult.stored["SduiTemplates/r/shared-v1"] = nil
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("SurfaceA")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			surfaceKey = "SurfaceB",
			templates = { ["shared-v1"] = template("shared-v1") },
			mapping = { Body = "shared-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		local ApplyLiveFunction1: (any) -> () = WorldResultResult.applyLive
		local config1 = {
			surfaceKey = "SurfaceB",
			templates = { ["b-v2"] = template("b-v2") },
			mapping = { Body = "b-v2" }
		}
		ApplyLiveFunction1({
			surfaceKey = config1.surfaceKey or "Flyout",
			locale = config1.locale or "en_us",
			templates = config1.templates,
			mapping = config1.mapping,
			isCompleteMapping = config1.isCompleteMapping == true,
			literals = config1.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/shared-v1"]).toBe("body:shared-v1")
	end)
	ItFunction("SHOULD keep a repaired body in either visit order when one save repoints A away and adds B", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		for i = 1, 8 do
			for _, value in {
				{ `SurfaceA{i}`, `SurfaceB{i}` },
				{ `SurfaceB{i}`, `SurfaceA{i}` }
			} do
				local SurfaceKey = value[1]
				local SurfaceKey1 = value[2]
				local WorldResult, WorldResult2 = world()
				WorldResult.seed({
					bodies = { ["shared-v1"] = true },
					surfaces = { [SurfaceKey] = { { "Body", "shared-v1" } } }
				})
				WorldResult.stored["SduiTemplates/t/shared-v1"] = nil
				WorldResult.stored["SduiTemplates/r/shared-v1"] = nil
				local WorldResultResult = WorldResult2()
				WorldResultResult.setUser("1")
				WorldResultResult.getMapping(SurfaceKey)
				local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
				local config = {
					surfaceKey = SurfaceKey,
					templates = { ["a-v2"] = template("a-v2") },
					mapping = { Body = "a-v2" }
				}
				ApplyLiveFunction({
					surfaceKey = config.surfaceKey or "Flyout",
					locale = config.locale or "en_us",
					templates = config.templates,
					mapping = config.mapping,
					isCompleteMapping = config.isCompleteMapping == true,
					literals = config.literals
				})
				local ApplyLiveFunction1: (any) -> () = WorldResultResult.applyLive
				local config1 = {
					surfaceKey = SurfaceKey1,
					templates = { ["shared-v1"] = template("shared-v1") },
					mapping = { Body = "shared-v1" }
				}
				ApplyLiveFunction1({
					surfaceKey = config1.surfaceKey or "Flyout",
					locale = config1.locale or "en_us",
					templates = config1.templates,
					mapping = config1.mapping,
					isCompleteMapping = config1.isCompleteMapping == true,
					literals = config1.literals
				})
				WorldResult.flush()
				ExpectFunction(WorldResult.stored["SduiTemplates/t/shared-v1"]).toBe("body:shared-v1")
				ExpectFunction(WorldResult.stored[`SduiTemplates/m/{SurfaceKey1}/1`]).toBe("Body\tshared-v1\tbundle-2")
			end
		end
	end)
	ItFunction("SHOULD compare at most a bounded number of literals with storage per save, and store them all", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local Literals = {}
		
		for i = 1, 100 do
			Literals[`key{i}`] = `text {i}`
		end
		local config = { literals = Literals }
		WorldResultResult.applyLive({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.take()
		WorldResult.step()
		local Count = 0
		
		for _, value in WorldResult.take() do
			if string.sub(value, 1, 4) == "get " then
				Count += 1
			end
		end
		ExpectFunction(Count).toBeLessThan(50)
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/key100"]).toBe("text 100")
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/key1"]).toBe("text 1")
	end)
	ItFunction("SHOULD write a valid live copy over a stored body that failed to decode", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({ surfaces = { Flyout = { { "FlyoutBody", "bad-v1" } } } })
		WorldResult.stored["SduiTemplates/t/bad-v1"] = "corrupt"
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			templates = { ["bad-v1"] = template("bad-v1") },
			mapping = { FlyoutBody = "bad-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/t/bad-v1"]).toBe("body:bad-v1")
	end)
	ItFunction("SHOULD keep an entry above a dropped slot when the slot count key was evicted", function()
		-- upvalues: world (upval), template (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({
			bodies = { ["a-v1"] = true, ["b-v1"] = true },
			surfaces = { Flyout = { { "Alpha", "a-v1" }, { "Bravo", "b-v1" } } }
		})
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		WorldResultResult.getMapping("Flyout")
		local ApplyLiveFunction: (any) -> () = WorldResultResult.applyLive
		local config = {
			isCompleteMapping = true,
			templates = { ["b-v1"] = template("b-v1") },
			mapping = { Bravo = "b-v1" }
		}
		ApplyLiveFunction({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		WorldResult.stored["SduiTemplates/m/Flyout/n"] = nil
		local WorldResultResult1 = WorldResult2()
		WorldResultResult1.setUser("1")
		ExpectFunction(WorldResultResult1.getMapping("Flyout").Bravo).toBe("b-v1")
	end)
	ItFunction("SHOULD not persist an empty literal, and drop the older stored text it replaces", function()
		-- upvalues: world (upval), ExpectFunction (upval)
		local WorldResult, WorldResult2 = world()
		WorldResult.seed({ literals = { en_us = { k1 = "Old" } } })
		local WorldResultResult = WorldResult2()
		WorldResultResult.setUser("1")
		local config = { literals = { k1 = "", k9 = "" } }
		WorldResultResult.applyLive({
			surfaceKey = config.surfaceKey or "Flyout",
			locale = config.locale or "en_us",
			templates = config.templates,
			mapping = config.mapping,
			isCompleteMapping = config.isCompleteMapping == true,
			literals = config.literals
		})
		WorldResult.flush()
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/k1"]).toBeNil()
		ExpectFunction(WorldResult.stored["SduiTemplates/l/en_us/k9"]).toBeNil()
		ExpectFunction(WorldResultResult.resolveTranslation({ map_key = "k1" }, "Flyout")).toBe("")
	end)
end)
DescribeFunction("templateLocale", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), TemplateLocaleModule (copy)
	ItFunction("SHOULD turn a hyphenated RobloxLocaleId into the underscore template locale and leave an underscore one", function()
		-- upvalues: ExpectFunction (upval), TemplateLocaleModule (upval)
		ExpectFunction(TemplateLocaleModule.toTemplateLocale("ja-jp")).toBe("ja_jp")
		ExpectFunction(TemplateLocaleModule.toTemplateLocale("en-US")).toBe("en_us")
		ExpectFunction(TemplateLocaleModule.toTemplateLocale("zh_cjv")).toBe("zh_cjv")
		ExpectFunction(TemplateLocaleModule.FALLBACK).toBe("en_us")
	end)
end)