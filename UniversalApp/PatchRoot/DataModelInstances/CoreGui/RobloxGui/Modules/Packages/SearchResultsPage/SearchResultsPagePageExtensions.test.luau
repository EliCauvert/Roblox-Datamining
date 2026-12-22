local SearchResultsPage = script:FindFirstAncestor("SearchResultsPage")
local Parent = SearchResultsPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SduiLoggerTelemetryModule = require(Parent.SduiBuilder.Generated.SduiLoggerTelemetry)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local SearchResultsPageDefinitionModule = require(SearchResultsPage.Generated.SearchResultsPageDefinition)
local SearchResultsPagePageExtensionsModule = require(script.Parent.SearchResultsPagePageExtensions)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BeforeEachFunction = JestGlobalsModule.beforeEach
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function keyOf(TopResultsSearchUuid)
	-- upvalues: SearchResultsPagePageExtensionsModule (copy)
	return SearchResultsPagePageExtensionsModule.dataKey({
		searchKeyword = "cats",
		searchUuid = "container",
		gamesSearchUuid = "g",
		playersSearchUuid = "p",
		globalSessionId = "g",
		topResultsSearchUuid = TopResultsSearchUuid
	})
end

DescribeFunction("SearchResultsPage data key", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), keyOf (copy)
	ItFunction("is SearchPage joined to the Top tab's uuid, not the container's searchUuid", function()
		-- upvalues: ExpectFunction (upval), keyOf (upval)
		ExpectFunction(keyOf("abc-123")).toBe("SearchPage-abc-123")
	end)
	ItFunction("differs for each search, so a new search never reuses the last one's data", function()
		-- upvalues: ExpectFunction (upval), keyOf (upval)
		ExpectFunction(keyOf("a")).never.toBe(keyOf("b"))
	end)
end)
DescribeFunction("SearchResultsPage empty keyword", function()
	-- upvalues: ItFunction (copy), SearchResultsPagePageExtensionsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD be a stub for an empty keyword and no other, so no request is sent", function()
		-- upvalues: SearchResultsPagePageExtensionsModule (upval), ExpectFunction (upval)
		local IsStubFunction = SearchResultsPagePageExtensionsModule.isStub
		ExpectFunction(IsStubFunction({ searchKeyword = "" })).toBe(true)
		ExpectFunction(IsStubFunction({ searchKeyword = "cats" })).toBe(false)
	end)
end)
DescribeFunction("SearchResultsPage empty rule", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), SearchResultsPagePageExtensionsModule (copy), ItFunction (copy), ExpectFunction (copy), SduiLoggerTelemetryModule (copy), SduiErrorsModule (copy), SearchResultsPageDefinitionModule (copy)
	local v1 = nil
	BeforeEachFunction(function()
		-- upvalues: v1 (ref), Callback (upval), InstallTestEnvironmentModule (upval)
		v1 = Callback()
		InstallTestEnvironmentModule()
	end)
	
	local function emptyFor(p1)
		-- upvalues: SearchResultsPagePageExtensionsModule (upval)
		return SearchResultsPagePageExtensionsModule.isEmpty(function(p2)
			-- upvalues: p1 (copy)
			return if p2 == "search_results_feed" then p1 else nil
		end)
	end
	
	ItFunction("SHOULD not be empty without a feed yet", function()
		-- upvalues: ExpectFunction (upval), emptyFor (copy)
		ExpectFunction(emptyFor(nil)).toBe(false)
	end)
	ItFunction("SHOULD be empty when the order is missing and the map is empty, and not when the map has entries", function()
		-- upvalues: ExpectFunction (upval), emptyFor (copy)
		ExpectFunction(emptyFor({ entry_map = {} })).toBe(true)
		ExpectFunction(emptyFor({ entry_map = { a = {} } })).toBe(false)
	end)
	ItFunction("SHOULD report a mismatched order and map as an SDUI error, and not two empty or two filled ones", function()
		-- upvalues: v1 (ref), SduiLoggerTelemetryModule (upval), SearchResultsPagePageExtensionsModule (upval), ExpectFunction (upval), SduiErrorsModule (upval), SearchResultsPageDefinitionModule (upval)
		local function details()
			-- upvalues: v1 (upval), SduiLoggerTelemetryModule (upval)
			local List = {}
			
			for _, value in v1.recorded.telemetry do
				if value.config.eventName == SduiLoggerTelemetryModule.eventNames.DiscoverySdui_ErrorDetails then
					table.insert(List, value)
				end
			end
			return List
		end
		
		local config = { entry_order = {}, entry_map = {} }
		local _ = SearchResultsPagePageExtensionsModule.isEmpty(function(p1)
			-- upvalues: config (copy)
			return if p1 == "search_results_feed" then config else nil
		end)
		local config1 = { entry_order = { "a" }, entry_map = { a = {} } }
		local _ = SearchResultsPagePageExtensionsModule.isEmpty(function(p1)
			-- upvalues: config1 (copy)
			return if p1 == "search_results_feed" then config1 else nil
		end)
		ExpectFunction(#details()).toBe(0)
		local config2 = { entry_order = { "a" }, entry_map = {} }
		local _ = SearchResultsPagePageExtensionsModule.isEmpty(function(p1)
			-- upvalues: config2 (copy)
			return if p1 == "search_results_feed" then config2 else nil
		end)
		local DetailsResult = details()
		ExpectFunction(#DetailsResult).toBe(1)
		ExpectFunction(DetailsResult[1].data.customFields.errorType).toBe(SduiErrorsModule.SduiErrorType.InvalidFeedInResponse)
		ExpectFunction(DetailsResult[1].data.customFields.name).toBe("useIsSearchResultsPageEmpty")
		ExpectFunction(DetailsResult[1].data.customFields.page).toBe(SearchResultsPageDefinitionModule.route)
	end)
	ItFunction("SHOULD be empty when either the order or the map is empty", function()
		-- upvalues: ExpectFunction (upval), emptyFor (copy)
		ExpectFunction(emptyFor({ entry_order = {}, entry_map = { a = {} } })).toBe(true)
		ExpectFunction(emptyFor({ entry_order = { "a" }, entry_map = {} })).toBe(true)
		ExpectFunction(emptyFor({ entry_order = { "a" }, entry_map = { a = {} } })).toBe(false)
	end)
end)