local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local Callback = require(Parent.Dev.AppShellDev.View.React.testEntries)(AfterEachFunction)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local HttpService = game:GetService("HttpService")
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local KeepListContentModule = require(Parent.RobloxAppHost.keepListContent)
local PageFixturesModule = require(Parent.RobloxAppHost.pageFixtures)
local RecordedChartsFeedModule = require(Parent.RobloxAppHost.recordedChartsFeed)
local GetFunction = require(Parent.PageRuntime.ViewModelTree).get
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local SduiPageTelemetryModule = require(Parent.SduiBuilder.Generated.SduiPageTelemetry)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiProtobufResponseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers
local PageFixturesModule1 = require(Parent.PageFixtures.PageFixtures)
local ParsePageEntriesFromResponse = GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse
AfterEachFunction(function()
	-- upvalues: GetSduiProtobufResponseHelpersFunction (copy), ParsePageEntriesFromResponse (copy), SetRuntimeHostFunction (copy), Jest (copy)
	GetSduiProtobufResponseHelpersFunction().parsePageEntriesFromResponse = ParsePageEntriesFromResponse
	SetRuntimeHostFunction(nil)
	Jest.restoreAllMocks()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.resetModules()
end)

local function openCharts(p1, p2)
	-- upvalues: PageFixturesModule1 (copy), CreateTestRobloxAppHostModule (copy), Flags (copy), PageFixturesModule (copy), Jest (copy), SetRuntimeHostFunction (copy), KeepListContentModule (copy), Parent (copy), InstallAppSduiModule (copy), Callback (copy)
	local EventNames = {}
	local Fixtures = PageFixturesModule1.Charts.fixtures
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule({
		flags = Flags,
		fixtures = PageFixturesModule({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Fixtures (copy), p1 (copy)
						return { response = Fixtures.load()[p1] }
					end
				}
			}
		})
	})
	Jest.spyOn(TestRobloxAppHostModule.analytics, "logCounter").mockImplementation(function(p3)
		-- upvalues: EventNames (copy)
		table.insert(EventNames, p3.eventName)
	end)
	SetRuntimeHostFunction(TestRobloxAppHostModule)
	
	if p2 ~= nil then
		KeepListContentModule(Fixtures.load()[p1], p2)
	end
	require(Parent.AppSdui.View.React.registerAppSdui)()
	InstallAppSduiModule()
	
	return TestRobloxAppHostModule, Callback(PageFixturesModule1.Charts.load(), {}), EventNames
end

local function _(p1)
	-- upvalues: WaitUntilModule (copy)
	WaitUntilModule(function()
		-- upvalues: p1 (copy)
		return p1.hasRoot(false)
	end, "the page's root", 200)
end

local _ = function(List, p1): number
	local Total = 0
	
	for _, value in List do
		Total += if value == p1 then 1 else 0
	end
	return Total
end

local _ = function(p2)
	local Keys = {}
	
	for _, value in p2.listItems(false) do
		table.insert(Keys, value.key)
	end
	return Keys
end

local _ = function(p3): number
	-- upvalues: HttpService (copy), PageFixturesModule1 (copy), RecordedChartsFeedModule (copy)
	local Count = 0
	
	for _ in RecordedChartsFeedModule.feedOf((HttpService:JSONDecode(PageFixturesModule1.Charts.fixtures.load()[p3]))).entry_map do
		Count += 1
	end
	return Count
end

local _ = function(p4): boolean
	local MountedItems = if p4.name == "CollectionCarousel" then p4.viewModel.mountedItems else nil
	
	return MountedItems ~= nil and MountedItems(false)(false).itemRecords.count > 0
end

local function scrollFeedChildKeys()
	-- upvalues: GetFunction (copy)
	local Keys = {}
	
	local function walk(Children): boolean
		-- upvalues: Keys (copy), walk (copy)
		local Rows = nil
		for _, child in Children do
			Rows = if child.name == "VerticalFeed" then child.viewModel.rows else nil
			
			if Rows ~= nil then
				for _, value in Rows(false) do
					table.insert(Keys, value.key)
				end
				return true
			elseif walk(child.children) then
				return true
			end
		end
		return false
	end
	
	walk(GetFunction().roots())
	
	return Keys
end

local function findCarousel(p4)
	-- upvalues: findCarousel (copy)
	local Carousel = nil
	for _, child in p4.children do
		local MountedItems = if child.name == "CollectionCarousel" then child.viewModel.mountedItems else nil
		
		if MountedItems ~= nil and MountedItems(false)(false).itemRecords.count > 0 then
			return child
		end
		Carousel = findCarousel(child)
		
		if Carousel ~= nil then
			return Carousel
		end
	end
	return nil
end

DescribeFunction("Charts List content", function()
	-- upvalues: ItFunction (copy), openCharts (copy), WaitUntilModule (copy), ExpectFunction (copy), SduiPageTelemetryModule (copy), HttpService (copy), PageFixturesModule1 (copy), RecordedChartsFeedModule (copy), scrollFeedChildKeys (copy), GetSduiLoggerFunction (copy), Jest (copy), SduiErrorsModule (copy), findCarousel (copy), GetFunction (copy)
	ItFunction("SHOULD switch from its Scroll default to List once, count it once, and keep its row keys on a refresh", function()
		-- upvalues: openCharts (upval), WaitUntilModule (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval), HttpService (upval), PageFixturesModule1 (upval), RecordedChartsFeedModule (upval)
		local _, ResponseList2, ResponseList3 = openCharts("responseList")
		local ViewModel = ResponseList2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel (copy)
			return ViewModel.hasRoot(false)
		end, "the page's root", 200)
		ExpectFunction(ViewModel.content(false)).toBe("list")
		local LuaAppSduiPageContentSwitched = SduiPageTelemetryModule.eventNames.LuaAppSdui_PageContentSwitched
		local Total = 0
		
		for _, value in ResponseList3 do
			Total += if value == LuaAppSduiPageContentSwitched then 1 else 0
		end
		ExpectFunction(Total).toBe(1)
		local Keys = {}
		
		for _, value1 in ViewModel.listItems(false) do
			table.insert(Keys, value1.key)
		end
		local ToBeFunction: (any) -> () = ExpectFunction(#Keys).toBe
		local Count = 0
		
		for _ in RecordedChartsFeedModule.feedOf((HttpService:JSONDecode(PageFixturesModule1.Charts.fixtures.load().responseList))).entry_map do
			Count += 1
		end
		ToBeFunction(Count + 1)
		local t = {}
		
		for _, key in Keys do
			ExpectFunction(t[key]).toBeNil()
			t[key] = true
		end
		ViewModel.sdui(false).resource.refresh({ cause = "retry" }):expect()
		task.wait()
		local Keys1 = {}
		
		for _, value2 in ViewModel.listItems(false) do
			table.insert(Keys1, value2.key)
		end
		ExpectFunction(Keys1).toEqual(Keys)
		ExpectFunction(ViewModel.content(false)).toBe("list")
		local LuaAppSduiPageContentSwitched1 = SduiPageTelemetryModule.eventNames.LuaAppSdui_PageContentSwitched
		local Total1 = 0
		
		for _, value3 in ResponseList3 do
			Total1 += if value3 == LuaAppSduiPageContentSwitched1 then 1 else 0
		end
		ExpectFunction(Total1).toBe(1)
		ResponseList2.dispose()
	end)
	ItFunction("SHOULD stay Scroll with no list content in the response", function()
		-- upvalues: openCharts (upval), WaitUntilModule (upval), ExpectFunction (upval), SduiPageTelemetryModule (upval)
		local _, Response2, Response3 = openCharts("response")
		local ViewModel = Response2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel (copy)
			return ViewModel.hasRoot(false)
		end, "the page's root", 200)
		ExpectFunction(ViewModel.content(false)).toBe("scroll")
		ExpectFunction(ViewModel.sduiRoot(false)).never.toBeNil()
		local Keys = {}
		
		for _, value in ViewModel.listItems(false) do
			table.insert(Keys, value.key)
		end
		ExpectFunction(#Keys).toBe(0)
		local LuaAppSduiPageContentSwitched = SduiPageTelemetryModule.eventNames.LuaAppSdui_PageContentSwitched
		local Total = 0
		
		for _, value1 in Response3 do
			Total += if value1 == LuaAppSduiPageContentSwitched then 1 else 0
		end
		ExpectFunction(Total).toBe(0)
		Response2.dispose()
	end)
	ItFunction("SHOULD keep the Scroll feed's child keys as its row keys", function()
		-- upvalues: openCharts (upval), WaitUntilModule (upval), scrollFeedChildKeys (upval), ExpectFunction (upval)
		local _, Response2 = openCharts("response")
		local ViewModel = Response2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel (copy)
			return ViewModel.hasRoot(false)
		end, "the page's root", 200)
		local ScrollFeedChildKeysResult = scrollFeedChildKeys()
		Response2.dispose()
		local _, ResponseList2 = openCharts("responseList")
		local ViewModel1 = ResponseList2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel1 (copy)
			return ViewModel1.hasRoot(false)
		end, "the page's root", 200)
		ExpectFunction(#ScrollFeedChildKeysResult).toBeGreaterThan(0)
		local Keys = {}
		
		for _, value in ResponseList2.viewModel.listItems(false) do
			table.insert(Keys, value.key)
		end
		ExpectFunction(table.move(Keys, 1, #ScrollFeedChildKeysResult, 1, {})).toEqual(ScrollFeedChildKeysResult)
		ResponseList2.dispose()
	end)
	ItFunction("SHOULD report a missing items prop once and stay Scroll", function()
		-- upvalues: GetSduiLoggerFunction (upval), Jest (upval), SduiErrorsModule (upval), openCharts (upval), WaitUntilModule (upval), ExpectFunction (upval)
		local Total = 0
		local SduiLogger = GetSduiLoggerFunction()
		local ReportErrorFunction = SduiLogger.reportError
		Jest.spyOn(SduiLogger, "reportError").mockImplementation(function(FailedToBuildChildren, ...)
			-- upvalues: Total (ref), SduiErrorsModule (upval), ReportErrorFunction (copy)
			Total += if FailedToBuildChildren == SduiErrorsModule.SduiErrorType.FailedToBuildChildren then 1 else 0
			
			return ReportErrorFunction(FailedToBuildChildren, ...)
		end)
		local _, Response2 = openCharts("response", { fullPage = { listContent = { itemsProp = "nope" } } })
		local ViewModel = Response2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel (copy)
			return ViewModel.hasRoot(false)
		end, "the page's root", 200)
		WaitUntilModule(function(): boolean
			-- upvalues: Total (ref)
			return Total >= 1
		end, "the failed-to-build report")
		ExpectFunction(ViewModel.content(false)).toBe("scroll")
		ExpectFunction(Total).toBe(1)
		Response2.dispose()
	end)
	ItFunction("SHOULD build every row with no unknown component or action type", function()
		-- upvalues: openCharts (upval), WaitUntilModule (upval), Jest (upval), GetSduiLoggerFunction (upval), SduiErrorsModule (upval), ExpectFunction (upval), findCarousel (upval), GetFunction (upval)
		local _, ResponseList2 = openCharts("responseList")
		local ViewModel = ResponseList2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel (copy)
			return ViewModel.hasRoot(false)
		end, "the page's root", 200)
		local List = {}
		Jest.spyOn(GetSduiLoggerFunction(), "reportError").mockImplementation(function(NoComponentRegistered, p5)
			-- upvalues: SduiErrorsModule (upval), List (copy)
			local Message = if type(p5) == "table" then p5.message else nil
			
			if NoComponentRegistered == SduiErrorsModule.SduiErrorType.NoComponentRegistered or type(Message) == "string" and (string.find(Message, "Could not find action", 1, true) ~= nil or string.find(Message, "Could not map actionType", 1, true) ~= nil) then
				table.insert(List, (tostring(NoComponentRegistered)))
			end
		end)
		local Keys = {}
		
		for _, value in ViewModel.listItems(false) do
			table.insert(Keys, value.key)
		end
		ExpectFunction(#Keys).toBeGreaterThan(0)
		local Keys1 = {}
		
		for _, value1 in ViewModel.listItems(false) do
			table.insert(Keys1, value1.key)
		end
		for _, key in Keys1 do
			ViewModel.listMounts.mount(key)
		end
		ExpectFunction((findCarousel({ children = GetFunction().roots() }))).never.toBeNil()
		ExpectFunction(List).toEqual({})
		ResponseList2.dispose()
	end)
	ItFunction("SHOULD keep a carousel's offset across its row's recycle", function()
		-- upvalues: openCharts (upval), WaitUntilModule (upval), findCarousel (upval), GetFunction (upval), ExpectFunction (upval)
		local _, ResponseList2 = openCharts("responseList")
		local ViewModel = ResponseList2.viewModel
		WaitUntilModule(function()
			-- upvalues: ViewModel (copy)
			return ViewModel.hasRoot(false)
		end, "the page's root", 200)
		local Keys = {}
		
		for _, value in ViewModel.listItems(false) do
			table.insert(Keys, value.key)
		end
		local Key = Keys[1]
		local MountResult: () -> () = ViewModel.listMounts.mount(Key)
		local Carousel = findCarousel({ children = GetFunction().roots() })
		local ViewModel1 = Carousel.viewModel
		ViewModel1.onCanvasPositionChanged({ CanvasPosition = Vector2.new(120, 0) })
		MountResult()
		ExpectFunction(Carousel.attached(false)).toBe(false)
		ViewModel.listMounts.mount(Key)
		ExpectFunction(findCarousel({ children = GetFunction().roots() }).viewModel).toBe(ViewModel1)
		local AncestryChanged = {
			Connect = function()
				return { Disconnect = function() end }
			end
		}
		local config = {
			AbsoluteWindowSize = Vector2.new(500, 100),
			AbsolutePosition = Vector2.zero,
			AbsoluteSize = Vector2.new(500, 100),
			AncestryChanged = AncestryChanged,
			CanvasSize = UDim2.fromOffset(5000, 100),
			CanvasPosition = Vector2.zero,
			GetPropertyChangedSignal = function()
				-- upvalues: AncestryChanged (copy)
				return AncestryChanged
			end
		}
		local List = {}
		ViewModel1.onScrollingFrameChanged((setmetatable({}, {
			__index = config,
			__newindex = function(_, Key, p5)
				-- upvalues: List (copy), config (copy)
				if Key == "CanvasPosition" then
					table.insert(List, p5.X)
				end
				config[Key] = p5
			end
		})))
		ExpectFunction(List[1]).toBe(120)
		ViewModel1.onScrollingFrameChanged(nil)
		ResponseList2.dispose()
	end)
end)