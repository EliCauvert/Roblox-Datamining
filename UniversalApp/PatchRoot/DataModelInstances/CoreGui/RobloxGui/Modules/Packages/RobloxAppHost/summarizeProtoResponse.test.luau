local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HttpService = game:GetService("HttpService")
local SignalsModule = require(Parent.Signals)
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)
local HandleSduiApiResponseModule = require(Parent.SduiBuilder.Response.handleSduiApiResponse)
local EncodeProtoFixtureModule = require(RobloxAppHost.encodeProtoFixture)
local RecordedChartsFeedModule = require(RobloxAppHost.recordedChartsFeed)
local SummarizeProtoResponseModule = require(RobloxAppHost.summarizeProtoResponse)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local GetChartsPageResponse = require(Parent.ServiceContractsProto).apppageplatform.charts.charts_page.GetChartsPageResponse

local function primeSurface()
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), Parent (copy), InstallAppSduiModule (copy), HttpService (copy), GetSduiProtobufResponseHelpersFunction (copy), HandleSduiApiResponseModule (copy), GetChartsPageResponse (copy), EncodeProtoFixtureModule (copy), SignalsModule (copy), GetSduiTemplateStoreModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
	require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
	InstallAppSduiModule()
	local Fixtures = require(Parent.PageFixtures.PageFixtures).Charts.fixtures
	local Data = HttpService:JSONDecode(require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures).response)
	local SduiProtobufResponseHelpers = GetSduiProtobufResponseHelpersFunction()
	local t = {}
	HandleSduiApiResponseModule(GetChartsPageResponse.decode(buffer.fromstring((EncodeProtoFixtureModule(Fixtures.proto, HttpService:JSONEncode(Data))))), {
		surfaceKey = "Games",
		enableTemplateCache = true,
		parseTemplateEntriesFromResponse = SduiProtobufResponseHelpers.parseTemplateEntriesFromResponse,
		parsePageEntriesFromResponse = SduiProtobufResponseHelpers.parsePageEntriesFromResponse,
		getInputDataSignalsForRequest = function(Key)
			-- upvalues: t (copy), SignalsModule (upval)
			if t[Key] == nil then
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				t[Key] = { get = Signal, set = Signal2 }
			end
			return t[Key]
		end
	})
	local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
	local Copy = table.clone(SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId("Games"))
	ExpectFunction((next(Copy))).never.toBeNil()
	table.clear(CallbackResult.calls)
	table.clear(CallbackResult.recorded.telemetry)
	
	return CallbackResult, Data, Fixtures, SduiTemplateStoreModule, Copy
end

DescribeFunction("summarizeProtoResponse", function()
	-- upvalues: ItFunction (copy), primeSurface (copy), EncodeProtoFixtureModule (copy), HttpService (copy), SummarizeProtoResponseModule (copy), ExpectFunction (copy), RecordedChartsFeedModule (copy)
	ItFunction("SHOULD resolve the templates a next page omits from the surface cache, writing nothing and raising nothing", function()
		-- upvalues: primeSurface (upval), EncodeProtoFixtureModule (upval), HttpService (upval), SummarizeProtoResponseModule (upval), ExpectFunction (upval)
		local PrimeSurfaceResult, PrimeSurfaceResult2, PrimeSurfaceResult3, PrimeSurfaceResult4, PrimeSurfaceResult5 = primeSurface()
		PrimeSurfaceResult2.templates = nil
		local SummarizeResult = SummarizeProtoResponseModule.summarize(PrimeSurfaceResult3.path, (EncodeProtoFixtureModule(PrimeSurfaceResult3.proto, HttpService:JSONEncode(PrimeSurfaceResult2))))
		ExpectFunction(SummarizeResult).never.toBeNil()
		ExpectFunction(SummarizeResult.line).toContain("is_placeholder=")
		ExpectFunction(SummarizeResult.line).never.toContain("the builder reported")
		ExpectFunction(PrimeSurfaceResult.calls).toEqual({})
		ExpectFunction(PrimeSurfaceResult.recorded.telemetry).toEqual({})
		ExpectFunction(PrimeSurfaceResult4.getCachedRobloxComponentToTemplateId("Games")).toEqual(PrimeSurfaceResult5)
		ExpectFunction(PrimeSurfaceResult4.getCachedRobloxComponentToTemplateId("ResponseLog")).toEqual({})
	end)
	ItFunction("SHOULD list a lazy entry's build error as a log line, not reach reportError", function()
		-- upvalues: primeSurface (upval), RecordedChartsFeedModule (upval), EncodeProtoFixtureModule (upval), HttpService (upval), SummarizeProtoResponseModule (upval), ExpectFunction (upval)
		local PrimeSurfaceResult, PrimeSurfaceResult2, PrimeSurfaceResult3 = primeSurface()
		RecordedChartsFeedModule.feedOf(PrimeSurfaceResult2).entry_map[next((RecordedChartsFeedModule.itemCarousels(PrimeSurfaceResult2)))].roblox_component = "NoSuchComponent"
		local SummarizeResult = SummarizeProtoResponseModule.summarize(PrimeSurfaceResult3.path, (EncodeProtoFixtureModule(PrimeSurfaceResult3.proto, HttpService:JSONEncode(PrimeSurfaceResult2))))
		ExpectFunction(SummarizeResult.line).toContain("the builder reported")
		ExpectFunction(SummarizeResult.line).toContain("NoSuchComponent")
		ExpectFunction(PrimeSurfaceResult.calls).toEqual({})
	end)
end)