local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ItFunction = JestGlobalsModule.it
local ExpectFunction = JestGlobalsModule.expect
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local GetSduiTemplateStoreModule = require(SduiBuilder.getSduiTemplateStore)
local SduiTemplateBundleModule = require(SduiBuilder.sduiTemplateBundle)
local SduiTemplateCodecModule = require(SduiBuilder.sduiTemplateCodec)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local TemplateLocaleModule = require(SduiBuilder.templateLocale)
local CreateKeyedClientStorageModule = require(Parent.Data.createKeyedClientStorage)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)

local function template(Name)
	return {
		kind = {
			type = "Header",
			value = { props = {}, shared = {}, name = Name }
		}
	}
end

local function live(SurfaceKey, p1)
	-- upvalues: GetSduiTemplateStoreModule (copy), TemplateLocaleModule (copy)
	GetSduiTemplateStoreModule().applyLive({
		surfaceKey = SurfaceKey,
		locale = TemplateLocaleModule.current(),
		templates = p1.templates,
		mapping = p1.mapping,
		isCompleteMapping = p1.isCompleteMapping == true,
		literals = p1.literals
	})
end

local function protoTemplate()
	-- upvalues: Parent (copy)
	local UiComponentSchema = require(Parent.ServiceContractsProto).apppageplatform.shared.ui_component_schema
	
	return UiComponentSchema.UiComponentSchema.decode(UiComponentSchema.UiComponentSchema.new({
		kind = {
			type = "view",
			value = UiComponentSchema.ViewSchema.new({})
		}
	}):encode())
end

local function _(Key)
	return { namespace = "Feature.Test", key = Key, map_key = Key }
end

DescribeFunction("getSduiTemplateStore", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetSduiTemplateStoreModule (copy), template (copy), live (copy), DescribeFunction (copy), SduiTemplateBundleModule (copy), CreateKeyedClientStorageModule (copy), v1 (ref), protoTemplate (copy), SduiTemplateCodecModule (copy), TemplateLocaleModule (copy), Jest (copy), SduiLoggerModule (copy)
	ItFunction("SHOULD return nil for non-existent template", function()
		-- upvalues: ExpectFunction (upval), GetSduiTemplateStoreModule (upval)
		ExpectFunction(GetSduiTemplateStoreModule().getTemplate("nonExistentTemplateId")).toBeNil()
	end)
	ItFunction("SHOULD return template after a response added it", function()
		-- upvalues: template (upval), live (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval)
		local Header = template("header")
		live("edp", { templates = { testTemplate = Header } })
		ExpectFunction(GetSduiTemplateStoreModule().getTemplate("testTemplate")).toBe(Header)
	end)
	DescribeFunction("surface template cache", function()
		-- upvalues: ItFunction (upval), live (upval), template (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval)
		ItFunction("SHOULD record and return robloxComponent -> templateId for a surface", function()
			-- upvalues: live (upval), template (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval)
			live("edp", {
				templates = {
					["tid-header"] = template("header"),
					["tid-footer"] = template("footer")
				},
				mapping = { Header = "tid-header", Footer = "tid-footer" }
			})
			ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("edp")).toEqual({ Header = "tid-header", Footer = "tid-footer" })
		end)
		ItFunction("SHOULD retain omitted rows and overwrite supplied ids under a page response's merge", function()
			-- upvalues: live (upval), template (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval)
			live("SearchAutocomplete", {
				templates = {
					["root-old"] = template("a"),
					["row-old"] = template("b"),
					["root-new"] = template("c")
				},
				mapping = {
					SearchAutocompleteList = "root-old",
					SearchAutocompleteSuggestion = "row-old"
				}
			})
			live("SearchLandingPage", {
				templates = { landing = template("d") },
				mapping = { SearchLandingRoot = "landing" }
			})
			live("SearchAutocomplete", { mapping = { SearchAutocompleteList = "root-new" } })
			ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("SearchAutocomplete")).toEqual({
				SearchAutocompleteList = "root-new",
				SearchAutocompleteSuggestion = "row-old"
			})
			ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("SearchLandingPage")).toEqual({ SearchLandingRoot = "landing" })
		end)
		ItFunction("SHOULD join surface mappings and bodies into the response-parser shape", function()
			-- upvalues: template (upval), live (upval), GetSduiTemplateStoreModule (upval), ExpectFunction (upval)
			local Header = template("header")
			local Footer = template("footer")
			live("edp", {
				templates = { ["tid-header"] = Header, ["tid-footer"] = Footer },
				mapping = { Header = "tid-header", Footer = "tid-footer" }
			})
			local EdpSurfaceTemplateMaps, EdpSurfaceTemplateMaps2 = GetSduiTemplateStoreModule().getSurfaceTemplateMaps("edp")
			ExpectFunction(GetSduiTemplateStoreModule().getTemplateForRobloxComponent("edp", "Header")).toBe(Header)
			ExpectFunction(EdpSurfaceTemplateMaps).toEqual({ ["tid-header"] = Header, ["tid-footer"] = Footer })
			ExpectFunction(EdpSurfaceTemplateMaps2).toEqual({ Header = Header, Footer = Footer })
		end)
	end)
	DescribeFunction("localized literals", function()
		-- upvalues: ItFunction (upval), GetSduiTemplateStoreModule (upval), live (upval), ExpectFunction (upval)
		ItFunction("SHOULD update supplied literals while retaining omitted cached literals", function()
			-- upvalues: GetSduiTemplateStoreModule (upval), live (upval), ExpectFunction (upval)
			local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
			live("SearchLandingPage", {
				literals = {
					landingTitle = "Landing",
					suggestionTitle = "Suggestions"
				}
			})
			live("SearchAutocomplete", { literals = { suggestionTitle = "Autres suggestions" } })
			ExpectFunction(SduiTemplateStoreModule.resolveTranslation({
				namespace = "Feature.Test",
				key = "landingTitle",
				map_key = "landingTitle"
			}, "SearchLandingPage")).toBe("Landing")
			ExpectFunction(SduiTemplateStoreModule.resolveTranslation({
				namespace = "Feature.Test",
				key = "suggestionTitle",
				map_key = "suggestionTitle"
			}, "SearchLandingPage")).toBe("Autres suggestions")
			ExpectFunction(SduiTemplateStoreModule.resolveTranslation({
				namespace = "Feature.Test",
				key = "missing",
				map_key = "missing"
			}, "SearchLandingPage")).toBeNil()
		end)
	end)
	DescribeFunction("cached sources", function()
		-- upvalues: ItFunction (upval), SduiTemplateBundleModule (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval), CreateKeyedClientStorageModule (upval), v1 (upval), live (upval), protoTemplate (upval), SduiTemplateCodecModule (upval), TemplateLocaleModule (upval), Jest (upval), SduiLoggerModule (upval)
		ItFunction("SHOULD serve and advertise the registered bundle's templates", function()
			-- upvalues: SduiTemplateBundleModule (upval), ExpectFunction (upval), GetSduiTemplateStoreModule (upval)
			SduiTemplateBundleModule.set({
				bundleId = "bundle-1",
				mappings = { Flyout = { FlyoutBody = "flyout-body-v1" } },
				templates = {
					["flyout-body-v1"] = function()
						return { body = "", compression = "none" }
					end
				},
				literals = function()
					return {}
				end
			})
			ExpectFunction(GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("Flyout")).toEqual({ FlyoutBody = "flyout-body-v1" })
		end)
		ItFunction("SHOULD write a live surface's entries to the user's storage after the frame, and nothing signed out", function()
			-- upvalues: CreateKeyedClientStorageModule (upval), v1 (upval), live (upval), protoTemplate (upval), ExpectFunction (upval), SduiTemplateCodecModule (upval), TemplateLocaleModule (upval)
			local KeyedClientStorageModule = CreateKeyedClientStorageModule(v1, "SduiTemplates/", 1)
			live("edp", {
				templates = { tid = protoTemplate() },
				mapping = { Header = "tid" }
			})
			ExpectFunction((KeyedClientStorageModule.get("m/edp/1"))).toBeNil()
			v1.advance(0)
			ExpectFunction((KeyedClientStorageModule.get("m/edp/1"))).toBe("Header\ttid\t")
			ExpectFunction((KeyedClientStorageModule.get("m/edp/n"))).toBe("1")
			ExpectFunction((KeyedClientStorageModule.get("r/tid"))).toBe("1")
			ExpectFunction(SduiTemplateCodecModule.decode((KeyedClientStorageModule.get("t/tid"))).kind.type).toBe("view")
			v1.set.userId(nil)
			live("edp", { literals = { title = "Title" } })
			v1.advance(0)
			ExpectFunction((KeyedClientStorageModule.get("l/" .. TemplateLocaleModule.current() .. "/title"))).toBeNil()
		end)
		ItFunction("SHOULD report each kind of cache failure under its own logger key", function()
			-- upvalues: Jest (upval), SduiLoggerModule (upval), SduiTemplateBundleModule (upval), v1 (upval), GetSduiTemplateStoreModule (upval), ExpectFunction (upval)
			local ReportError = Jest.spyOn(SduiLoggerModule, "reportError")
			SduiTemplateBundleModule.set({
				bundleId = "bundle-bad",
				mappings = { Flyout = { FlyoutBody = "flyout-body-v1" } },
				templates = {
					["flyout-body-v1"] = function()
						return { body = "not a template", compression = "none" }
					end
				},
				literals = function()
					return {}
				end
			})
			v1.set.userId(1)
			v1.set.storageReadRefusal("corrupt")
			local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
			ExpectFunction(SduiTemplateStoreModule.getTemplate("flyout-body-v1")).toBeNil()
			SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId("Other")
			local t = {}
			
			for _, call in ReportError.mock.calls do
				t[call[2].name] = true
			end
			ExpectFunction(t["SduiTemplateStore.decode"]).toBe(true)
			ExpectFunction(t["SduiTemplateStore.read"]).toBe(true)
			ReportError:mockRestore()
			v1.takeReportedErrors()
		end)
		ItFunction("SHOULD bump the revision of another surface showing a literal a live response changed", function()
			-- upvalues: GetSduiTemplateStoreModule (upval), live (upval), ExpectFunction (upval)
			local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
			live("Home", { literals = { title = "Old" } })
			local FlyoutSurfaceRevision = SduiTemplateStoreModule.getSurfaceRevision("Flyout")
			ExpectFunction(SduiTemplateStoreModule.resolveTranslation({
				namespace = "Feature.Test",
				key = "title",
				map_key = "title"
			}, "Flyout")).toBe("Old")
			live("Home", { literals = { title = "Old" } })
			ExpectFunction(FlyoutSurfaceRevision(false)).toBe(0)
			live("Home", { literals = { title = "New" } })
			ExpectFunction(FlyoutSurfaceRevision(false)).toBe(1)
			ExpectFunction(SduiTemplateStoreModule.resolveTranslation({
				namespace = "Feature.Test",
				key = "title",
				map_key = "title"
			}, "Flyout")).toBe("New")
		end)
	end)
end)