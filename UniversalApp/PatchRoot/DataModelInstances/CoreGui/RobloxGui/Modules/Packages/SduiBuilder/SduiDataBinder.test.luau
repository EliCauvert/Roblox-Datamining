local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local SduiDataBinderModule = require(SduiBuilder.SduiDataBinder)
local GetSduiClientPageScopeModule = require(SduiBuilder.getSduiClientPageScope)

local function _(p1, p2)
	-- upvalues: SignalsModule (copy)
	return {
		data = SignalsModule.createSignal(p1),
		status = SignalsModule.createSignal(p2)
	}
end

local FnResult = Jest.fn(function(Text, _)
	-- upvalues: SignalsModule (copy)
	return if Text == "missing" then nil else {
		data = SignalsModule.createSignal({ name = "Badge " .. Text, stats = { count = 7 } }),
		status = SignalsModule.createSignal("Ready")
	}
end)
local FnResult1 = Jest.fn()
local FnResult2 = Jest.fn()
local FnResult3 = Jest.fn(function(Entry, p1)
	return `{Entry[2]}:{p1}`, "Ready"
end)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy), InstallTestEnvironmentModule (copy), FnResult (copy), FnResult1 (copy), FnResult3 (copy), FnResult2 (copy)
	Callback()
	InstallTestEnvironmentModule({
		hydrationSources = {
			badge = {
				read = FnResult,
				calculateDerivedField = function(p1, p2)
					return if p1 == "shout" then string.upper(p2.name) else nil
				end,
				write = FnResult1
			},
			universe = { read = FnResult, resolveField = FnResult3 },
			marketplaceCatalogSort = {
				hydrationKey = "catalogSort",
				read = FnResult,
				write = FnResult2
			}
		}
	})
end)
DescribeFunction("SduiDataBinder.getFieldValue", function()
	-- upvalues: ItFunction (copy), SduiDataBinderModule (copy), ExpectFunction (copy), FnResult (copy)
	ItFunction("SHOULD read a dotted path from the source's data with its status", function()
		-- upvalues: SduiDataBinderModule (upval), ExpectFunction (upval)
		local BadgeFieldValue, BadgeFieldValue2 = SduiDataBinderModule.getFieldValue("badge", { "badge", "stats", "count" }, "1", false)
		ExpectFunction(BadgeFieldValue).toBe(7)
		ExpectFunction(BadgeFieldValue2).toBe("Ready")
	end)
	ItFunction("SHOULD fall back to the source's derived field for a top-level field", function()
		-- upvalues: ExpectFunction (upval), SduiDataBinderModule (upval)
		ExpectFunction((SduiDataBinderModule.getFieldValue("badge", { "badge", "shout" }, "1", false))).toBe("BADGE 1")
	end)
	ItFunction("SHOULD pass fetchIfMissing to the source's read", function()
		-- upvalues: FnResult (upval), SduiDataBinderModule (upval), ExpectFunction (upval)
		FnResult.mockClear()
		SduiDataBinderModule.getFieldValue("badge", { "badge", "name" }, "2", false, true)
		ExpectFunction(FnResult).toHaveBeenCalledWith("2", true)
	end)
	ItFunction("SHOULD bind nothing for a content type with no source or a path shorter than 2", function()
		-- upvalues: ExpectFunction (upval), SduiDataBinderModule (upval)
		ExpectFunction((SduiDataBinderModule.getFieldValue("creator", { "creator", "name" }, "1", false))).toBeNil()
		ExpectFunction((SduiDataBinderModule.getFieldValue("badge", { "badge" }, "1", false))).toBeNil()
	end)
	ItFunction("SHOULD error WHEN the source has no data object for the id", function()
		-- upvalues: ExpectFunction (upval), SduiDataBinderModule (upval)
		ExpectFunction(function()
			-- upvalues: SduiDataBinderModule (upval)
			SduiDataBinderModule.getFieldValue("badge", { "badge", "name" }, "missing", false)
		end).toThrow("No available data object for badge badge.name for id: missing")
	end)
	ItFunction("SHOULD call a source's resolveField instead of its read", function()
		-- upvalues: SduiDataBinderModule (upval), ExpectFunction (upval)
		ExpectFunction((SduiDataBinderModule.getFieldValue("universe", { "universe", "icon" }, "9", false))).toBe("icon:9")
	end)
end)
DescribeFunction("SduiDataBinder.updateDataStores", function()
	-- upvalues: ItFunction (copy), SduiDataBinderModule (copy), ExpectFunction (copy), FnResult1 (copy), FnResult2 (copy)
	ItFunction("SHOULD write each source's map under its hydration key", function()
		-- upvalues: SduiDataBinderModule (upval), ExpectFunction (upval), FnResult1 (upval), FnResult2 (upval)
		local Badge = { ["1"] = { name = "A" } }
		local CatalogSort = { topSort = { title = "Top" } }
		SduiDataBinderModule.updateDataStores({ badge = Badge, catalogSort = CatalogSort })
		ExpectFunction(FnResult1).toHaveBeenCalledWith(Badge, nil)
		ExpectFunction(FnResult2).toHaveBeenCalledWith(CatalogSort, nil)
	end)
	ItFunction("SHOULD tell every source's writer when the response is a stored copy", function()
		-- upvalues: SduiDataBinderModule (upval), ExpectFunction (upval), FnResult1 (upval)
		local Badge = { ["1"] = { name = "A" } }
		SduiDataBinderModule.updateDataStores({ badge = Badge }, true)
		ExpectFunction(FnResult1).toHaveBeenCalledWith(Badge, true)
	end)
end)
DescribeFunction("SduiDataBinder client content types", function()
	-- upvalues: ItFunction (copy), GetSduiClientPageScopeModule (copy), ExpectFunction (copy), SduiDataBinderModule (copy), Callback (copy), Jest (copy), InstallTestEnvironmentModule (copy)
	ItFunction("SHOULD read clientPageScope fields from the builder config's page scope", function()
		-- upvalues: GetSduiClientPageScopeModule (upval), ExpectFunction (upval), SduiDataBinderModule (upval)
		local DataBinderTest = GetSduiClientPageScopeModule("DataBinderTest")
		DataBinderTest.set("selected", "tab-2")
		ExpectFunction(SduiDataBinderModule.isClientContentType("clientPageScope")).toBe(true)
		ExpectFunction((SduiDataBinderModule.getFieldValueForClientContentType("clientPageScope", { "clientPageScope", "selected" }, false, { configKey = "DataBinderTest" }))).toBe("tab-2")
		ExpectFunction(DataBinderTest.get("selected")).toBe("tab-2")
	end)
	ItFunction("SHOULD dispatch a registered client content type to its source", function()
		-- upvalues: Callback (upval), Jest (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), SduiDataBinderModule (upval)
		Callback()
		local FnResult = Jest.fn(function(): number
			return 1
		end)
		InstallTestEnvironmentModule({ clientSources = { responsive = FnResult } })
		ExpectFunction((SduiDataBinderModule.getFieldValueForClientContentType("responsive", { "responsive", "screenWidth" }, false))).toBe(1)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
end)