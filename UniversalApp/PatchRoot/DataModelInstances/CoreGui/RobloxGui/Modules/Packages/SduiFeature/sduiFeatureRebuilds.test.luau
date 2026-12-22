local Parent = script:FindFirstAncestor("SduiFeature").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local TemplateLocaleModule = require(Parent.SduiBuilder.templateLocale)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetSduiFeatureStoreModule = require(script.Parent.getSduiFeatureStore)
local SduiFeatureRebuildsModule = require(script.Parent.sduiFeatureRebuilds)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local v1 = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), GetSduiLoggerFunction (copy)
	v1 = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule({
		getDependencies = function()
			-- upvalues: GetSduiLoggerFunction (upval)
			return { logger = GetSduiLoggerFunction() }
		end
	})
end)

local function shownData()
	-- upvalues: GetSduiClientPageScopeModule (copy)
	return {
		entries = {},
		inputData = {},
		pageScope = GetSduiClientPageScopeModule("RebuildsKey")
	}
end

local function register(List)
	-- upvalues: GetSduiTemplateStoreModule (copy), GetSduiFeatureStoreModule (copy), shownData (copy), SduiFeatureRebuildsModule (copy), TemplateLocaleModule (copy)
	local t = {}
	GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("RebuildsSurface")
	
	for _, value in List do
		t[value] = 0
		GetSduiFeatureStoreModule().entry(value).replaceData((shownData()))
		SduiFeatureRebuildsModule.register("RebuildsSurface", value, TemplateLocaleModule.current(), function()
			-- upvalues: t (copy), value (copy)
			t[value] += 1
			
			return nil
		end)
	end
	return t
end

local Count = 0

local function liveTemplate(): number
	-- upvalues: Count (ref), GetSduiTemplateStoreModule (copy)
	Count += 1
	GetSduiTemplateStoreModule().applyLive({
		surfaceKey = "RebuildsSurface",
		locale = "en_us",
		isCompleteMapping = true,
		templates = { [`rebuilds-{Count}`] = {} },
		mapping = { Title = `rebuilds-{Count}` }
	})
	
	return Count
end

ItFunction("SHOULD rebuild the other keys of a surface, not the key whose own response is applying", function()
	-- upvalues: register (copy), SduiFeatureRebuildsModule (copy), liveTemplate (copy), ExpectFunction (copy), SignalsExperimentalModule (copy), TemplateLocaleModule (copy)
	local RegisterResult = register({ "RebuildsKey-a", "RebuildsKey-b" })
	SduiFeatureRebuildsModule.applying("RebuildsSurface", "RebuildsKey-a", liveTemplate)
	ExpectFunction(RegisterResult).toEqual({ ["RebuildsKey-a"] = 0, ["RebuildsKey-b"] = 1 })
	SignalsExperimentalModule.batch(function()
		-- upvalues: SduiFeatureRebuildsModule (upval), liveTemplate (upval), TemplateLocaleModule (upval), RegisterResult (copy)
		SduiFeatureRebuildsModule.applying("RebuildsSurface", "RebuildsKey-a", liveTemplate)
		SduiFeatureRebuildsModule.register("RebuildsSurface", "RebuildsKey-a", TemplateLocaleModule.current(), function()
			-- upvalues: RegisterResult (upval)
			RegisterResult["RebuildsKey-a"] += 1
			
			return nil
		end)
	end)
	ExpectFunction(RegisterResult).toEqual({ ["RebuildsKey-a"] = 0, ["RebuildsKey-b"] = 2 })
	liveTemplate()
	ExpectFunction(RegisterResult).toEqual({ ["RebuildsKey-a"] = 1, ["RebuildsKey-b"] = 3 })
end)
ItFunction("SHOULD stop rebuilding a key once an identity reset cleared its data", function()
	-- upvalues: register (copy), liveTemplate (copy), ExpectFunction (copy), v1 (ref), GetSduiTemplateStoreModule (copy), GetSduiFeatureStoreModule (copy), shownData (copy), Jest (copy)
	local RegisterResult = register({ "RebuildsKey-c" })
	liveTemplate()
	ExpectFunction(RegisterResult["RebuildsKey-c"]).toBe(1)
	v1.set.userId(2)
	GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("RebuildsSurface")
	liveTemplate()
	ExpectFunction(RegisterResult["RebuildsKey-c"]).toBe(1)
	GetSduiFeatureStoreModule().entry("RebuildsKey-c").replaceData((shownData()))
	liveTemplate()
	ExpectFunction(RegisterResult["RebuildsKey-c"]).toBe(1)
	Jest.restoreAllMocks()
end)
ItFunction("SHOULD unregister a surface's keys at an identity reset, not at the next revision bump", function()
	-- upvalues: register (copy), v1 (ref), GetSduiFeatureStoreModule (copy), shownData (copy), GetSduiTemplateStoreModule (copy), liveTemplate (copy), ExpectFunction (copy), Jest (copy)
	local RegisterResult = register({ "RebuildsKey-d" })
	v1.set.userId(3)
	GetSduiFeatureStoreModule().entry("RebuildsKey-d").replaceData((shownData()))
	GetSduiTemplateStoreModule().getCachedRobloxComponentToTemplateId("RebuildsSurface")
	liveTemplate()
	ExpectFunction(RegisterResult["RebuildsKey-d"]).toBe(0)
	Jest.restoreAllMocks()
end)
ItFunction("SHOULD report a throwing rebuild and keep rebuilding the other keys", function()
	-- upvalues: register (copy), Jest (copy), GetSduiLoggerFunction (copy), GetSduiFeatureStoreModule (copy), shownData (copy), SduiFeatureRebuildsModule (copy), TemplateLocaleModule (copy), liveTemplate (copy), ExpectFunction (copy)
	local RegisterResult = register({ "RebuildsKey-f" })
	local MockImplementationResult = Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function() end)
	GetSduiFeatureStoreModule().entry("RebuildsKey-e").replaceData((shownData()))
	SduiFeatureRebuildsModule.register("RebuildsSurface", "RebuildsKey-e", TemplateLocaleModule.current(), function()
		error("rebuild failed")
	end)
	liveTemplate()
	ExpectFunction(RegisterResult["RebuildsKey-f"]).toBe(1)
	ExpectFunction(MockImplementationResult).toHaveBeenCalledTimes(1)
	ExpectFunction(MockImplementationResult.mock.calls[1][1]).toBe("FailedToBuildClientBindingConfig")
	ExpectFunction(MockImplementationResult.mock.calls[1][2].name).toBe("RebuildsSurface")
	ExpectFunction(MockImplementationResult.mock.calls[1][2].message).toContain("RebuildsKey-e")
	ExpectFunction(MockImplementationResult.mock.calls[1][3]).toBe("RebuildsSurface")
	Jest.restoreAllMocks()
end)