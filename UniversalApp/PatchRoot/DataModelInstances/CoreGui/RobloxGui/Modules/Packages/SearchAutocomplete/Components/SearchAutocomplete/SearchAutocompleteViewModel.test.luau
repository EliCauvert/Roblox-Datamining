local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
JestGlobalsModule.jest.mock(Parent.SduiBuilder.Response.decodeSduiResponse, function()
	-- upvalues: Parent (copy)
	return require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture).decode
end)
local SuggestionsFixtureModule = require(Parent.Dev.SearchAutocompleteDev.suggestionsFixture)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local SearchAutocompleteModule = require(Components.SearchAutocomplete)
local SearchAutocomplete = require(Parent.SearchAutocomplete.Generated.SearchAutocompleteSduiFeatures).SearchAutocomplete
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local v1 = nil
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), SuggestionsFixtureModule (copy)
	v1 = Callback()
	SuggestionsFixtureModule.install(v1)
end)
local config = {
	search_query = "obby",
	suggestion_type = "SUGGESTION_TYPE_QUERY"
}

local function create(p1, p2)
	-- upvalues: CreateViewModelParentModule (copy), List (copy), SignalsModule (copy), SearchAutocompleteModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ rootKey = "app" })
	table.insert(List, ViewModelParentModule2)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(p2)
	
	return ViewModelParentModule.createChild(SearchAutocompleteModule.definition, function(p3)
		-- upvalues: Signal (copy), Signal1 (copy)
		return { prefix = Signal(p3), maxHeight = Signal1(p3) }
	end)(false), Signal2, Signal2_1
end

DescribeFunction("SearchAutocomplete ViewModel", function()
	-- upvalues: ItFunction (copy), SuggestionsFixtureModule (copy), config (copy), create (copy), ExpectFunction (copy), v1 (ref), SearchAutocomplete (copy)
	ItFunction("SHOULD show nothing for the empty prefix and the held node once its prefix is held", function()
		-- upvalues: SuggestionsFixtureModule (upval), config (upval), create (upval), ExpectFunction (upval)
		SuggestionsFixtureModule.hold("ob", { config })
		local CreateResult, CreateResult2 = create("")
		ExpectFunction(CreateResult.node(false)).toBeNil()
		CreateResult2("ob")
		ExpectFunction(CreateResult.node(false)).never.toBeNil()
	end)
	ItFunction("SHOULD keep the previous prefix's node while a new prefix is still loading", function()
		-- upvalues: SuggestionsFixtureModule (upval), config (upval), create (upval), ExpectFunction (upval)
		SuggestionsFixtureModule.hold("ob", { config })
		local Ob, Ob2 = create("ob")
		local NodeResult = Ob.node(false)
		Ob2("obb")
		ExpectFunction(Ob.node(false)).toBe(NodeResult)
	end)
	ItFunction("SHOULD give the rows the displayed prefix in their analytics data, which a tap reads", function()
		-- upvalues: SuggestionsFixtureModule (upval), config (upval), create (upval), ExpectFunction (upval)
		SuggestionsFixtureModule.hold("ob", { config })
		local Ob, Ob2 = create("ob")
		
		local function _()
			-- upvalues: Ob (copy)
			return Ob.node(false).props(false).analyticsContext.localAnalyticsData.prefix
		end
		
		ExpectFunction(Ob.node(false).props(false).analyticsContext.localAnalyticsData.prefix).toBe("ob")
		Ob2("obb")
		ExpectFunction(Ob.node(false).props(false).analyticsContext.localAnalyticsData.prefix).toBe("ob")
	end)
	ItFunction("SHOULD show nothing, silently, for a prefix whose fetch failed", function()
		-- upvalues: SuggestionsFixtureModule (upval), config (upval), v1 (upval), create (upval), ExpectFunction (upval), SearchAutocomplete (upval)
		SuggestionsFixtureModule.hold("ob", { config })
		v1.respond(function()
			return { ok = false, status = 500, body = "", headers = {} }
		end)
		local Ob, Ob2 = create("ob")
		ExpectFunction(Ob.node(false)).never.toBeNil()
		Ob2("bad")
		pcall(SearchAutocomplete.fetch, { prefix = "bad" })
		ExpectFunction(Ob.node(false)).toBeNil()
		ExpectFunction(v1.takeReportedErrors()).toEqual({})
	end)
	ItFunction("SHOULD follow the maxHeight input", function()
		-- upvalues: create (upval), ExpectFunction (upval)
		local CreateResult, _, CreateResult3 = create("", 120)
		ExpectFunction(CreateResult.maxHeight(false)).toBe(120)
		CreateResult3(80)
		ExpectFunction(CreateResult.maxHeight(false)).toBe(80)
		CreateResult3(nil)
		ExpectFunction(CreateResult.maxHeight(false)).toBeNil()
	end)
end)