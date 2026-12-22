local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local CreateSduiAdapterModule = require(Parent.SduiPage.createSduiAdapter)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ChartsPageExtensionsModule = require(Charts.ChartsPageExtensions)
local ChartsDefinitionModule = require(Charts.Generated.ChartsDefinition)
local GetChartsPageRequest = ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageRequest
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
DefaultHostFlagsModuleResult.FFlagSduiChartsAudienceFilter = true
DefaultHostFlagsModuleResult.FStringTopSongsSortExploreApiPageType = "top_songs"
DefaultHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = false
DefaultHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = false

local function installHost()
	-- upvalues: Callback (copy), DefaultHostFlagsModuleResult (copy)
	return Callback({ viewport = Vector2.new(1200, 800) }, { flags = DefaultHostFlagsModuleResult })
end

local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ChartsDefinitionModule.sduiPage.configKey)

local function firstRequest()
	-- upvalues: CreateSduiAdapterModule (copy), ChartsDefinitionModule (copy), ChartsPageExtensionsModule (copy), GetChartsPageRequest (copy)
	return GetChartsPageRequest.decode(CreateSduiAdapterModule(ChartsDefinitionModule, ChartsPageExtensionsModule, {}).encodeRequest(ChartsDefinitionModule.data.request, nil).request.message:encode())
end

DescribeFunction("Charts request fields", function()
	-- upvalues: ItFunction (copy), installHost (copy), SduiClientPageScopeModule (copy), firstRequest (copy), ExpectFunction (copy), DefaultHostFlagsModuleResult (copy), ChartsPageExtensionsModule (copy)
	ItFunction("SHOULD carry the session and the page scope's filters without the streaming hints", function()
		-- upvalues: installHost (upval), SduiClientPageScopeModule (upval), firstRequest (upval), ExpectFunction (upval)
		installHost()
		SduiClientPageScopeModule.set("filterSelections", { device = "phone", ageGroup = "9_12", country = "" })
		local FirstRequestResult = firstRequest()
		ExpectFunction(FirstRequestResult.session_id).never.toBe("")
		ExpectFunction(FirstRequestResult.feed_page_token).toBe("")
		ExpectFunction(FirstRequestResult.device).toBe("phone")
		ExpectFunction(FirstRequestResult.age_group).toBe("9_12")
		ExpectFunction(FirstRequestResult.country).toBe("")
		ExpectFunction(FirstRequestResult.page_type).toBe("top_songs")
		ExpectFunction(FirstRequestResult.include_placeholders).toBeNil()
		SduiClientPageScopeModule.set("filterSelections", nil)
	end)
	ItFunction("SHOULD send include_placeholders only with both placeholder flags on", function()
		-- upvalues: DefaultHostFlagsModuleResult (upval), installHost (upval), ExpectFunction (upval), firstRequest (upval)
		DefaultHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = true
		DefaultHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = true
		installHost()
		ExpectFunction(firstRequest().include_placeholders).toBe(true)
		DefaultHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = false
		DefaultHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = false
	end)
	ItFunction("SHOULD merge entry_order only with both placeholder flags on", function()
		-- upvalues: ChartsPageExtensionsModule (upval), installHost (upval), ExpectFunction (upval), DefaultHostFlagsModuleResult (upval)
		local EntryOrderFunction = ChartsPageExtensionsModule.merge.entry_order
		installHost()
		ExpectFunction(EntryOrderFunction({ "a", "b" }, { "a" })).toBeNil()
		DefaultHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = true
		DefaultHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = true
		installHost()
		ExpectFunction(EntryOrderFunction({ "a", "b" }, { "a" })).toBe("replace")
		ExpectFunction(EntryOrderFunction({ "c" }, { "a" })).toBe("append")
		ExpectFunction(EntryOrderFunction({ "c" }, nil)).toBe("append")
		DefaultHostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders = false
		DefaultHostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport = false
	end)
end)