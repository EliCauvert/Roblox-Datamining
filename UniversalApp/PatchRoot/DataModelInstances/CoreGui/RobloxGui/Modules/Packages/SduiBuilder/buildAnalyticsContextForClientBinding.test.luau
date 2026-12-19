local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FnResult = Jest.fn(function() end)

local function _(): number
	-- upvalues: FnResult (copy)
	return #FnResult.mock.calls
end

Jest.mock(SduiBuilder.SduiLogger, function()
	-- upvalues: FnResult (copy)
	return { reportError = FnResult }
end)
local BuildAnalyticsContextForClientBindingModule = require(SduiBuilder.buildAnalyticsContextForClientBinding)
local config = {
	appPage = "TEST_APP_PAGE",
	debugName = "TEST_DEBUG_NAME",
	getTemplateForRobloxComponent = Jest.fn(),
	getPropBuilder = Jest.fn(),
	resolveLocalizedLiteral = Jest.fn()
}
DescribeFunction("buildAnalyticsContextForClientBinding", function()
	-- upvalues: ItFunction (copy), BuildAnalyticsContextForClientBindingModule (copy), config (copy), ExpectFunction (copy), FnResult (copy)
	ItFunction("should create context with analyticsLiterals only", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule({ field1 = "value1", field2 = 123 }, nil, nil, config)
		ExpectFunction(AnalyticsContextForClientBindingModule).toBeDefined()
		local AnalyticsDataSnapshot = AnalyticsContextForClientBindingModule:getAnalyticsDataSnapshot()
		ExpectFunction(AnalyticsDataSnapshot.field1).toBe("value1")
		ExpectFunction(AnalyticsDataSnapshot.field2).toBe(123)
	end)
	ItFunction("should create context with analyticsLiterals and analyticsComputeds", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule({ literalField = "literal" }, {
			computedField = function(_)
				return { data = "computed" }
			end,
			computedNumber = function(_)
				return { data = 42 }
			end
		}, nil, config)
		ExpectFunction(AnalyticsContextForClientBindingModule).toBeDefined()
		local AnalyticsDataSnapshot = AnalyticsContextForClientBindingModule:getAnalyticsDataSnapshot()
		ExpectFunction(AnalyticsDataSnapshot.literalField).toBe("literal")
		ExpectFunction(AnalyticsDataSnapshot.computedField).toBe("computed")
		ExpectFunction(AnalyticsDataSnapshot.computedNumber).toBe(42)
	end)
	ItFunction("should handle localAnalyticsData overriding analyticsLiterals", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule({ field1 = "original", field2 = "keep" }, nil, nil, config)
		AnalyticsContextForClientBindingModule:setLocalAnalyticsData({ field1 = "updated", field3 = "new" })
		local AnalyticsDataSnapshot = AnalyticsContextForClientBindingModule:getAnalyticsDataSnapshot()
		ExpectFunction(AnalyticsDataSnapshot.field1).toBe("updated")
		ExpectFunction(AnalyticsDataSnapshot.field2).toBe("keep")
		ExpectFunction(AnalyticsDataSnapshot.field3).toBe("new")
	end)
	ItFunction("should include parent analytics data in ancestor snapshot", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule({}, nil, {
			analyticsData = { parentField = "parentValue" },
			ancestorAnalyticsData = { ancestorField = "ancestorValue" }
		}, config)
		ExpectFunction(AnalyticsContextForClientBindingModule).toBeDefined()
		local AncestorAnalyticsDataSnapshot = AnalyticsContextForClientBindingModule:getAncestorAnalyticsDataSnapshot()
		ExpectFunction(AncestorAnalyticsDataSnapshot.parentField).toBe("parentValue")
		ExpectFunction(AncestorAnalyticsDataSnapshot.ancestorField).toBe("ancestorValue")
	end)
	ItFunction("should delegate getCollectionData to parent", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local config1 = { collectionId = "test" }
		ExpectFunction((BuildAnalyticsContextForClientBindingModule({}, nil, {
			getCollectionData = function()
				-- upvalues: config1 (copy)
				return config1
			end
		}, config):getCollectionData())).toBe(config1)
	end)
	ItFunction("should return nil for getCollectionData when no parent", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		ExpectFunction((BuildAnalyticsContextForClientBindingModule({}, nil, nil, config):getCollectionData())).toBe(nil)
	end)
	ItFunction("should merge parent data with ancestor data correctly", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local AncestorAnalyticsDataSnapshot = BuildAnalyticsContextForClientBindingModule({}, nil, {
			analyticsData = { sharedKey = "parentValue", parentOnly = "parent" },
			ancestorAnalyticsData = { sharedKey = "ancestorValue", ancestorOnly = "ancestor" }
		}, config):getAncestorAnalyticsDataSnapshot()
		ExpectFunction(AncestorAnalyticsDataSnapshot.sharedKey).toBe("parentValue")
		ExpectFunction(AncestorAnalyticsDataSnapshot.parentOnly).toBe("parent")
		ExpectFunction(AncestorAnalyticsDataSnapshot.ancestorOnly).toBe("ancestor")
	end)
	ItFunction("should update localAnalyticsData between snapshots", function()
		-- upvalues: BuildAnalyticsContextForClientBindingModule (upval), config (upval), ExpectFunction (upval)
		local AnalyticsContextForClientBindingModule = BuildAnalyticsContextForClientBindingModule({ field = "original" }, nil, nil, config)
		ExpectFunction(AnalyticsContextForClientBindingModule:getAnalyticsDataSnapshot().field).toBe("original")
		AnalyticsContextForClientBindingModule:setLocalAnalyticsData({ field = "updated" })
		ExpectFunction(AnalyticsContextForClientBindingModule:getAnalyticsDataSnapshot().field).toBe("updated")
	end)
	ItFunction("should log error and have nil value if analyticsComputed has error", function()
		-- upvalues: FnResult (upval), config (upval), BuildAnalyticsContextForClientBindingModule (upval), ExpectFunction (upval)
		local CountCalls = #FnResult.mock.calls
		local Copy = table.clone(config)
		Copy.errorContext = {
			fullName = "Home.Feed.Carousel[continuePlaying].GameTile",
			rctPath = "Feed.Carousel.GameTile",
			templateId = "game-tile-template"
		}
		ExpectFunction(BuildAnalyticsContextForClientBindingModule({ field = "original" }, {
			badField = function(_)
				return error("Error happened")
			end
		}, nil, Copy).analyticsData.badField).toBe(nil)
		ExpectFunction(#FnResult.mock.calls).toBe(CountCalls + 1)
		local CallEntry = FnResult.mock.calls[CountCalls + 1][2]
		
		for _, value in { "fullName", "rctPath", "templateId" } do
			ExpectFunction(CallEntry[value]).toBe(Copy.errorContext[value])
		end
	end)
end)