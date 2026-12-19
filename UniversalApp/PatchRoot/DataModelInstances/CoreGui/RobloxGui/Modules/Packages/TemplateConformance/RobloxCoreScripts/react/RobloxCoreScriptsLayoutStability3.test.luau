local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local DiffLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayout
local FindNamedFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).findNamed
local FindOverflowModule = require(Parent.Dev.LayoutCoreDev.findOverflow)
local FindScrollBodyFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).findScrollBody
local MissingLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).missingLayout
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local ScrollReachFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).scrollReach
local ScrollToEndFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).scrollToEnd
local TestIdEndingWithFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).testIdEndingWith
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }), function() end
	end
end)
local v1 = 0
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy), v1 (ref)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), v1 (upval)
		return SignalsModule.createSignal(v1), function() end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Display.createSystemBarInsets, function()
	return function()
		return function()
			return { bottom = 0, right = 0 }
		end, function() end
	end
end)
local v2 = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), v2 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return (setmetatable({
		FoundationProvider = function(Tbl)
			-- upvalues: v2 (upval), TypedReactModule (copy), RequireActualResult (copy)
			local Copy = table.clone(Tbl)
			Copy.overlayGui = Copy.overlayGui or v2
			local Copy1 = table.clone(Copy.preferences or {})
			Copy1.reducedMotion = true
			Copy.preferences = Copy1
			
			return TypedReactModule.createElement(RequireActualResult.FoundationProvider, Copy)
		end
	}, { __index = RequireActualResult }))
end)
Jest.mock(Parent.Squads.getSquadsFacade, function()
	-- upvalues: Parent (copy)
	return function()
		-- upvalues: Parent (upval)
		return require(Parent.Dev.SquadsDev.createFakeSquads)()
	end
end)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsWithDisplayModule: (any) -> () = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local FoundationModule = require(Parent.Foundation)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local RobloxCoreScriptsCasesModule = require(script.Parent.Parent.RobloxCoreScriptsCases)
local RobloxCoreScriptsPagesModule = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPages)
local ActFunction = ReactTestingLibraryModule.act
local list = {
	{ name = "compact 500x900", size = Vector2.new(500, 900) },
	{ name = "wide 1200x800", size = Vector2.new(1200, 800) }
}
local List = {}
local List1 = {}
local Size = list[2].size
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())

local function createRobloxAppHost(p1)
	-- upvalues: AllOnHostFlagsModuleResult (copy), RecordedFixturesModule (copy), RobloxCoreScriptsPagesModule (copy), CreateTestDisplayStoreModule (copy), Size (ref), List1 (copy), CreateTestRobloxAppHostModule (copy), List (copy)
	local Copy = table.clone(p1 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	Copy.transport = nil
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(RobloxCoreScriptsPagesModule)
	
	function Copy.createDisplayStore()
		-- upvalues: CreateTestDisplayStoreModule (upval), Size (upval), List1 (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({
			viewport = Size,
			guiService = game:GetService("GuiService")
		})
		table.insert(List1, TestDisplayStoreModule)
		
		return TestDisplayStoreModule
	end
	
	local TestRobloxAppHostModule, TestRobloxAppHostModule2 = CreateTestRobloxAppHostModule(Copy)
	table.insert(List, TestRobloxAppHostModule2)
	
	return TestRobloxAppHostModule
end

Jest.mock(Parent.RobloxAppHost.createRobloxAppHost, function()
	-- upvalues: createRobloxAppHost (ref)
	return function(p1)
		-- upvalues: createRobloxAppHost (upval)
		return createRobloxAppHost(p1)
	end
end)

local function launch()
	-- upvalues: Parent (copy), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), TypedReactModule (copy)
	local RobloxCoreScripts = require(Parent.RobloxCoreScripts.RobloxCoreScripts).createRobloxCoreScripts({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
		pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
	})
	local RuntimeHost = RuntimeHostModule.getRuntimeHost()
	AwaitFontsPreloadedModule(RuntimeHost.getDisplayStore(), RuntimeHost)
	
	return {
		app = RobloxCoreScripts.app,
		element = TypedReactModule.createElement(require(Parent.RobloxCoreScripts.View.React.RobloxCoreScriptsReact), { app = RobloxCoreScripts }),
		destroy = RobloxCoreScripts.destroy
	}
end

local List2 = {}
local List3 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List2 (copy), List3 (copy), List (copy), List1 (copy), v1 (ref), RuntimeHostModule (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List2 do
		pcall(value.launched.destroy)
	end
	table.clear(List2)
	
	for _, value1 in List3 do
		value1:Destroy()
	end
	table.clear(List3)
	
	for _, value2 in List do
		value2.stop()
	end
	table.clear(List)
	table.clear(List1)
	v1 = 0
	RuntimeHostModule.setRuntimeHost(nil)
end)
FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mountAt(Size1, p1)
	-- upvalues: Size (ref), List3 (copy), v2 (ref), launch (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), List1 (copy), ReactTestingLibraryModule (copy), List2 (copy)
	Size = Size1
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List3, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Size1.X, Size1.Y)
	Frame.BackgroundTransparency = 1
	Frame.ClipsDescendants = true
	Frame.Parent = ScreenGui
	local Frame1 = if p1 == nil or p1.overlay == nil then Frame else p1.overlay
	v2 = Frame1
	local LaunchResult = launch()
	local Element = TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame1 }, {
		OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = Frame1 }),
		Root = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(Size1.X, Size1.Y)
		}, { App = LaunchResult.element })
	})
	local v3 = nil
	v3 = {
		result = nil,
		launched = LaunchResult,
		holder = Frame,
		root = Frame:FindFirstChild("Root"),
		store = List1[#List1],
		headerFitOf = function(p2)
			-- upvalues: LaunchResult (copy)
			local Items = {}
			
			for _, value in LaunchResult.app.chrome.headerFitOf(p2).items(false) do
				table.insert(Items, {
					drawn = true,
					id = value.id,
					widths = { min = value.width, max = value.width }
				})
			end
			return { items = Items }
		end,
		render = function()
			-- upvalues: v3 (ref), ReactTestingLibraryModule (upval), Element (copy), Frame (copy)
			v3.result = ReactTestingLibraryModule.render(Element, { container = Frame })
			v3.root = Frame:FindFirstChild("Root")
		end
	}
	table.insert(List2, v3)
	
	if p1 == nil or not p1.isRenderDeferred then
		v3.render()
	end
	return v3
end

local function open(App, p2)
	-- upvalues: RuntimeHostModule (copy)
	if p2.open == "dialog" then
		RuntimeHostModule.getRuntimeHost().showDialog({ route = p2.route, routeParameters = p2.routeParameters })
		
		return
	else
		App.shell.commands.navigate(p2.route, p2.routeParameters)
	end
end

local function describeHits(List)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, `{value.kind} {value.path} {tostring(value.rect)} in {tostring(value.parentRect)}{if value.other then ` vs {value.other}` else ""}`)
	end
	return List1
end

local LayoutCasesModule = require(script.Parent.Parent.Parent.LayoutCases)
local RouteSelectionModule = require(script.Parent.Parent.Parent.RouteSelection)
local Count = 0

local function itInPart(p2, Callback, p3)
	-- upvalues: Count (ref), ItFunction (copy)
	Count += 1
	
	if (Count - 1) % 3 + 1 == 3 then
		if p3 == nil then
			ItFunction(p2, function()
				-- upvalues: Callback (copy)
				Callback()
			end)
			
			return
		end
		ItFunction(p2, function()
			-- upvalues: Callback (copy)
			Callback()
		end, p3)
	end
end

local function _(p2: number, p3, Callback, p4)
	-- upvalues: ItFunction (copy)
	if (p2 - 1) % 3 + 1 == 3 then
		if p4 == nil then
			ItFunction(p3, function()
				-- upvalues: Callback (copy)
				Callback()
			end)
			
			return
		end
		ItFunction(p3, function()
			-- upvalues: Callback (copy)
			Callback()
		end, p4)
	end
end

local _ = function(p2, p3, p4)
	-- upvalues: RouteSelectionModule (copy), RobloxCoreScriptsCasesModule (copy), itInPart (copy)
	if RouteSelectionModule.isInitialSelectedFor(RobloxCoreScriptsCasesModule.initial) then
		itInPart(p2, function()
			-- upvalues: p3 (copy)
			p3()
		end, p4)
	end
end

local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")

if not PlatformFlagsAllOnProbe then
	error("PlatformFlagsAllOnProbe is not readable: the flag mode cannot be told")
end
local AllOn: string = if PlatformFlagsAllOnProbe2 == true then "allOn" else "default"

local function versionParts(Text: string)
	local List = {}
	
	for i in string.gmatch(Text, "%d+") do
		table.insert(List, (tonumber(i)))
	end
	return List
end

local function releaseIncluded(Release, FoundationVersion): boolean
	-- upvalues: versionParts (copy)
	if Release == "unreleased" then
		return false
	end
	local VersionPartsResult = versionParts(Release)
	local VersionPartsResult1 = versionParts(FoundationVersion)
	local VersionPartsResultEntry = nil
	local VersionPartsResultEntry1 = nil
	
	for i = 1, math.max(#VersionPartsResult, #VersionPartsResult1) do
		VersionPartsResultEntry = VersionPartsResult[i] or 0
		VersionPartsResultEntry1 = VersionPartsResult1[i] or 0
		
		if VersionPartsResultEntry ~= VersionPartsResultEntry1 then
			return VersionPartsResultEntry < VersionPartsResultEntry1
		end
	end
	return true
end

local function tieOf(Value)
	-- upvalues: LayoutCasesModule (copy), releaseIncluded (copy), AllOn (copy)
	for _, storyTy in LayoutCasesModule.storyTies do
		if not releaseIncluded(storyTy.release or "unreleased", LayoutCasesModule.foundationVersion) then
			local Tied = storyTy.tied or {}
			for _, value in Tied do
				if (value.modes == nil or table.find(value.modes, AllOn) ~= nil) and table.find(value.cases or {}, Value) then
					return value
				end
			end
		end
	end
	return nil
end

local function expectNoOverflow(p2, Holder, InitialName, Message)
	-- upvalues: WaitForLayoutModule (copy), FindOverflowModule (copy), describeHits (copy), tieOf (copy)
	WaitForLayoutModule(p2.holder)
	local OverflowModule = FindOverflowModule(Holder)
	local DescribeHitsResult = describeHits(OverflowModule)
	local TieOfResult = if Message then tieOf(Message) else nil
	
	if TieOfResult ~= nil then
		local Hits = TieOfResult.hits or {}
		
		if #Hits == 0 then
			error(`"{Message}" is tied to {TieOfResult.story} without "hits": name the hit(s) it is tied to ("overflow <path>")`)
		end
		local t = {}
		local List = {}
		
		for i, value in OverflowModule do
			local Text: string = `{value.kind} {value.path}`
			
			if table.find(Hits, Text) then
				t[Text] = true
			else
				table.insert(List, DescribeHitsResult[i])
			end
		end
		if #List > 0 then
			error(`{InitialName}: {#List} layout hits besides the tied {TieOfResult.story}:\n{table.concat(List, "\n")}`)
		end
		for _, hit in Hits do
			if not t[hit] then
				error(`stale tie: "{Message}" is tied to {TieOfResult.story}, but "{hit}" no longer occurs: remove it from the tie`)
			end
		end
		print(`{Message}: tied to {TieOfResult.story} ({#Hits} expected hits)`)
		
		return
	elseif #DescribeHitsResult > 0 then
		error(`{InitialName}: {#DescribeHitsResult} layout hits:\n{table.concat(DescribeHitsResult, "\n")}`)
	end
end

local LayoutComparisonModule = require(script.Parent.Parent.Parent.react.LayoutComparison)
local StepFrameModule = CreateStepFrameModule(ActFunction)
local Flag = false
local List4 = {}
local Callback = createRobloxAppHost

createRobloxAppHost = function(p3)
	-- upvalues: Callback (copy), Flag (ref), List4 (copy)
	local CallbackResult = Callback(p3)
	local RequestFunction = CallbackResult.transport.request
	CallbackResult.transport = table.clone(CallbackResult.transport)
	
	function CallbackResult.transport.request(p4, Callback, ...)
		-- upvalues: RequestFunction (copy), Flag (upval), List4 (upval)
		return RequestFunction(p4, function(p5)
			-- upvalues: Flag (upval), List4 (upval), Callback (copy)
			if Flag then
				table.insert(List4, function()
					-- upvalues: Callback (upval), p5 (copy)
					Callback(p5)
				end)
				
				return
			else
				Callback(p5)
			end
		end, ...)
	end
	
	return CallbackResult
end

AfterEachFunction(function()
	-- upvalues: LayoutComparisonModule (copy), Flag (ref), List4 (copy)
	table.clear(LayoutComparisonModule.ancestorTestIds)
	table.clear(LayoutComparisonModule.recordedParent)
	table.clear(LayoutComparisonModule.recordedFrom)
	Flag = false
	table.clear(List4)
end)

local _ = function(p3, p4, ShouldIncludeHidden)
	-- upvalues: RunLayoutFramesFunction (copy), StepFrameModule (copy), ActFunction (copy), open (copy)
	return RunLayoutFramesFunction(p3.holder, {
		waitFrame = StepFrameModule,
		step = function()
			-- upvalues: ActFunction (upval), open (upval), p3 (copy), p4 (copy)
			ActFunction(function()
				-- upvalues: open (upval), p3 (upval), p4 (upval)
				open(p3.launched.app, p4)
			end)
		end,
		shouldIncludeHidden = ShouldIncludeHidden
	})
end

local function windowOf(Settled, Route)
	for _, value in Settled.byInstance do
		if value.testId ~= nil and string.match(value.testId, "^HeaderKey%-(.+)%-%d+$") == Route then
			return value
		end
	end
	return nil
end

local _ = function(p3)
	-- upvalues: RobloxCoreScriptsCasesModule (copy)
	for _, cas in RobloxCoreScriptsCasesModule.cases do
		if cas.open == "push" and cas.route ~= p3.route then
			return cas
		end
	end
	return nil
end

local _ = function(p4)
	-- upvalues: RouteSelectionModule (copy), RobloxCoreScriptsCasesModule (copy)
	if RouteSelectionModule.isCaseSelected(p4) then
		return true
	end
	if p4.open ~= "push" then
		return false
	end
	local v4 = nil
	
	for _, cas in RobloxCoreScriptsCasesModule.cases do
		if cas.open == "push" and cas.route ~= p4.route then
			v4 = cas
			break
		end
	end
	return v4 ~= nil and RouteSelectionModule.isCaseSelected(v4)
end

local function expectWindow(p5, p6, p7, Message, p8)
	-- upvalues: windowOf (copy), LayoutComparisonModule (copy), RobloxCoreScriptsCasesModule (copy), RunLayoutFramesFunction (copy), StepFrameModule (copy), Flag (ref), ActFunction (copy), open (copy), DiffLayoutFunction (copy), MissingLayoutFunction (copy)
	local App = p5.launched.app
	
	if not App.shell.state.activeContext(false).isWindow then return end
	local WindowOfResult = windowOf(p6.settled, p7.route)
	
	if WindowOfResult == nil then
		error(`{Message}: a window context, but no HeaderKey-{p7.route}-* frame in the settled frame`)
	end
	local WindowOfResultInstance = WindowOfResult.instance
	
	local function isWindowFrame(p9): boolean
		-- upvalues: WindowOfResultInstance (copy)
		return p9.instance == WindowOfResultInstance
	end
	
	local List = {}
	
	for i, frame in p6.frames do
		LayoutComparisonModule.sameFrame(List, `{Message} window F{i} vs settled`, frame, p6.settled, isWindowFrame, {})
	end
	local WindowOfResultRect = WindowOfResult.rect
	local AbsoluteSize = p5.holder.AbsoluteSize
	
	if WindowOfResultRect.x < 0 or WindowOfResultRect.y < p8 or AbsoluteSize.X < WindowOfResultRect.x + WindowOfResultRect.width or AbsoluteSize.Y < WindowOfResultRect.y + WindowOfResultRect.height then
		table.insert(List, `{Message}: window at {LayoutComparisonModule.rectText(WindowOfResultRect)}, outside the area below the top inset {p8} in {AbsoluteSize.X}x{AbsoluteSize.Y}`)
	end
	local v5 = nil
	
	for _, cas in RobloxCoreScriptsCasesModule.cases do
		if cas.open == "push" and cas.route ~= p7.route then
			v5 = cas
			break
		end
	end
	if v5 ~= nil then
		RunLayoutFramesFunction(p5.holder, { waitFrame = StepFrameModule })
		local SampledResult = LayoutComparisonModule.sampled(p5.holder, { shouldIncludeHidden = true })
		local BothResult = LayoutComparisonModule.both(LayoutComparisonModule.notSlot, LayoutComparisonModule.surfacesOf(SampledResult, v5.route).covered)
		local FilteredResult = LayoutComparisonModule.filtered(SampledResult, BothResult)
		
		if FilteredResult.count == 0 then
			table.insert(List, `{Message}: the window draws no page surface to cover`)
		end
		Flag = true
		local RunLayoutFramesResult = RunLayoutFramesFunction(p5.holder, {
			shouldIncludeHidden = true,
			waitFrame = StepFrameModule,
			step = function()
				-- upvalues: ActFunction (upval), open (upval), p5 (copy), v5 (copy)
				ActFunction(function()
					-- upvalues: open (upval), p5 (upval), v5 (upval)
					open(p5.launched.app, v5)
				end)
			end
		})
		Flag = false
		
		if not App.shell.state.activeContext(false).isWindow then
			table.insert(List, `{Message}: {v5.route} pushed in the window left the window`)
		end
		local Copy = table.clone(RunLayoutFramesResult.frames)
		table.insert(Copy, RunLayoutFramesResult.settled)
		
		for i1, value in Copy do
			LayoutComparisonModule.add(List, `{Message} push {v5.route} in the window, covered F{i1}`, LayoutComparisonModule.changeLines(DiffLayoutFunction(FilteredResult, LayoutComparisonModule.filtered(value, BothResult), "instance")))
			LayoutComparisonModule.add(List, `{Message} push {v5.route} in the window, covered F{i1} element removed`, MissingLayoutFunction(FilteredResult, value))
		end
	end
	if #List > 0 then
		error(`{Message}: {#List} window hits:\n{table.concat(List, "\n")}`)
	end
end

DescribeFunction("RobloxCoreScripts layout", function()
	-- upvalues: Parent (copy), AfterEachFunction (copy), mountAt (copy), list (copy), RobloxCoreScriptsCasesModule (copy), LayoutCasesModule (copy), WaitForLayoutModule (copy), ItFunction (copy), createRobloxAppHost (ref), ActFunction (copy), RouteSelectionModule (copy), Count (ref), expectNoOverflow (copy), FindNamedFunction (copy), FindOverflowModule (copy), describeHits (copy), RunLayoutFramesFunction (copy), StepFrameModule (copy), open (copy), expectWindow (copy), v1 (ref), RuntimeHostModule (copy), ExpectFunction (copy), TestIdEndingWithFunction (copy), FindScrollBodyFunction (copy), ScrollReachFunction (copy), ScrollToEndFunction (copy)
	local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
	local list1 = {
		{ suffix = "", size = nil },
		{
			suffix = " Largest text",
			size = Enum.PreferredTextSize.Largest
		}
	}
	local Callback = nil
	AfterEachFunction(function()
		-- upvalues: Callback (ref)
		if Callback ~= nil then
			Callback()
			Callback = nil
		end
	end)
	
	local function _(Vector, p9)
		-- upvalues: Callback (ref), SetTestPreferredTextSizeModule (copy), mountAt (upval)
		if p9.size ~= nil then
			Callback = SetTestPreferredTextSizeModule(p9.size)
		end
		return (mountAt(Vector))
	end
	
	local _ = function()
		-- upvalues: list1 (copy), list (upval), RobloxCoreScriptsCasesModule (upval), LayoutCasesModule (upval)
		local t = {}
		
		for _, value in list1 do
			for _, value1 in list do
				t[`RobloxCoreScripts: initial at {value1.size.X}{value.suffix}`] = true
				
				for _, cas in RobloxCoreScriptsCasesModule.cases do
					t[`RobloxCoreScripts: {cas.route} ({cas.open}) at {value1.size.X}{value.suffix}`] = true
				end
			end
		end
		for _, storyTy in LayoutCasesModule.storyTies do
			local Tied = storyTy.tied or {}
			for _, value2 in Tied do
				local Cases = value2.cases or {}
				for _, cas1 in Cases do
					if string.sub(cas1, 1, 19) == "RobloxCoreScripts: " and not t[cas1] then
						error(`{storyTy.testId or storyTy.story}: the tie to {value2.story} names "{cas1}", a case this suite has no case for`)
					end
				end
			end
		end
	end
	
	local _ = function()
		-- upvalues: RobloxCoreScriptsCasesModule (upval)
		local t = {}
		
		for _, cas in RobloxCoreScriptsCasesModule.cases do
			local Text: string = `{cas.route} ({cas.open})`
			
			if t[Text] then
				error(`RobloxCoreScripts: two cases are named "{Text}"; a tie to one of them would name both`)
			end
			t[Text] = true
		end
	end
	
	local function v109()
		-- upvalues: mountAt (upval), list (upval), WaitForLayoutModule (upval)
		WaitForLayoutModule(mountAt(list[1].size).holder)
	end
	
	ItFunction("the app mounts and settles at its compact viewport without an error", function()
		-- upvalues: v109 (copy)
		v109()
	end)
	
	local function v110()
		-- upvalues: Parent (upval), createRobloxAppHost (upval), mountAt (upval), list (upval), WaitForLayoutModule (upval), ActFunction (upval)
		local Unknown, Unknown2 = require(Parent.Signals).createSignal("unknown")
		local List = {}
		local Callback = createRobloxAppHost
		
		createRobloxAppHost = function(p9)
			-- upvalues: Unknown (copy), Callback (copy), List (copy)
			local Copy = table.clone(p9 or {})
			Copy.signInState = Unknown
			local CallbackResult = Callback(Copy)
			local List1 = {}
			table.insert(List, List1)
			local GetThemeFunction = CallbackResult.getTheme
			
			function CallbackResult.getTheme(p10)
				-- upvalues: GetThemeFunction (copy), List1 (copy)
				local Theme = GetThemeFunction(p10)
				table.insert(List1, `{Theme.name} / {Theme.colorMode}`)
				
				return Theme
			end
			
			return CallbackResult
		end
		
		local Success, Result = pcall(function()
			-- upvalues: mountAt (upval), list (upval), WaitForLayoutModule (upval), ActFunction (upval), Unknown2 (copy)
			local MountAtResult = mountAt(list[1].size)
			WaitForLayoutModule(MountAtResult.holder)
			ActFunction(function()
				-- upvalues: Unknown2 (upval)
				Unknown2("signedIn")
			end)
			WaitForLayoutModule(MountAtResult.holder)
		end)
		createRobloxAppHost = Callback
		
		if not Success then
			error(Result, 0)
		end
		if #List == 0 then
			error("the app built no host through createRobloxAppHost, so no theme was observed")
		end
		local Total = 0
		
		for _, value in List do
			Total += #value
		end
		if Total == 0 then
			error("no host the app built had its theme read, so no theme was observed")
		end
		for _, value1 in List do
			local t = {}
			
			for _, value2 in value1 do
				t[value2] = true
			end
			local List1 = {}
			
			for i in t do
				table.insert(List1, i)
			end
			table.sort(List1)
			
			if #List1 > 1 then
				error(`the launch drew {#List1} themes ({table.concat(List1, ", ")}); it draws one from the first frame`)
			end
		end
	end
	
	if RouteSelectionModule.isInitialSelectedFor(RobloxCoreScriptsCasesModule.initial) then
		local function v112()
			-- upvalues: v110 (copy)
			v110()
		end
		
		Count += 1
		
		if (Count - 1) % 3 + 1 == 3 then
			ItFunction("the launch draws one theme from the first render to the settled frame", function()
				-- upvalues: v112 (copy)
				v112()
			end)
		end
	end
	local v6 = nil
	for _, value1 in list1 do
		for _, value2 in list do
			local Message: string = `the initial state has no overflow ({value2.name}{value1.suffix})`
			
			local function v114()
				-- upvalues: value2 (copy), value1 (copy), Callback (ref), SetTestPreferredTextSizeModule (copy), mountAt (upval), expectNoOverflow (upval)
				local Size = value2.size
				
				if value1.size ~= nil then
					Callback = SetTestPreferredTextSizeModule(value1.size)
				end
				local MountAtResult = mountAt(Size)
				expectNoOverflow(MountAtResult, MountAtResult.holder, `initial ({value2.name}{value1.suffix})`, `RobloxCoreScripts: initial at {value2.size.X}{value1.suffix}`)
			end
			
			if RouteSelectionModule.isInitialSelectedFor(RobloxCoreScriptsCasesModule.initial) then
				local function v115()
					-- upvalues: v114 (copy)
					v114()
				end
				
				Count += 1
				
				if (Count - 1) % 3 + 1 == 3 then
					ItFunction(Message, function()
						-- upvalues: v115 (copy)
						v115()
					end)
				end
			end
			local Message1: string = `the affixed layer has no overflow ({value2.name}{value1.suffix})`
			
			local function v117()
				-- upvalues: value2 (copy), value1 (copy), Callback (ref), SetTestPreferredTextSizeModule (copy), mountAt (upval), WaitForLayoutModule (upval), FindNamedFunction (upval), FindOverflowModule (upval), describeHits (upval)
				local Size = value2.size
				
				if value1.size ~= nil then
					Callback = SetTestPreferredTextSizeModule(value1.size)
				end
				local MountAtResult = mountAt(Size)
				WaitForLayoutModule(MountAtResult.holder)
				local AffixedLayer = FindNamedFunction(MountAtResult.holder, "AffixedLayer")
				
				if AffixedLayer == nil then
					error("the app's shell draws no AffixedLayer")
				end
				local Message: string = `affixed layer ({value2.name}{value1.suffix})`
				WaitForLayoutModule(MountAtResult.holder)
				local DescribeHitsResult = describeHits((FindOverflowModule(AffixedLayer)))
				
				if #DescribeHitsResult > 0 then
					error(`{Message}: {#DescribeHitsResult} layout hits:\n{table.concat(DescribeHitsResult, "\n")}`)
				end
			end
			
			if RouteSelectionModule.isInitialSelectedFor(RobloxCoreScriptsCasesModule.initial) then
				local function v118()
					-- upvalues: v117 (copy)
					v117()
				end
				
				Count += 1
				
				if (Count - 1) % 3 + 1 == 3 then
					ItFunction(Message1, function()
						-- upvalues: v118 (copy)
						v118()
					end)
				end
			end
			for _, cas in RobloxCoreScriptsCasesModule.cases do
				local IsCaseSelected1 = nil
				if RouteSelectionModule.isCaseSelected(cas) then
					IsCaseSelected1 = true
				elseif cas.open == "push" then
					v6 = nil
					
					for _, cas2 in RobloxCoreScriptsCasesModule.cases do
						if cas2.open == "push" and cas2.route ~= cas.route then
							v6 = cas2
							break
						end
					end
					IsCaseSelected1 = v6 ~= nil and RouteSelectionModule.isCaseSelected(v6)
				else
					IsCaseSelected1 = false
				end
				if IsCaseSelected1 then
					local Message2: string = `{cas.route} ({cas.open}) has no overflow ({value2.name}{value1.suffix})`
					
					local function v125()
						-- upvalues: value2 (copy), value1 (copy), Callback (ref), SetTestPreferredTextSizeModule (copy), mountAt (upval), cas (copy), RunLayoutFramesFunction (upval), StepFrameModule (upval), ActFunction (upval), open (upval), expectNoOverflow (upval), expectWindow (upval)
						local Size = value2.size
						
						if value1.size ~= nil then
							Callback = SetTestPreferredTextSizeModule(value1.size)
						end
						local MountAtResult = mountAt(Size)
						local RunLayoutFramesResult = RunLayoutFramesFunction(MountAtResult.holder, {
							shouldIncludeHidden = nil,
							waitFrame = StepFrameModule,
							step = function()
								-- upvalues: ActFunction (upval), open (upval), MountAtResult (copy), cas (copy)
								ActFunction(function()
									-- upvalues: open (upval), MountAtResult (upval), cas (upval)
									open(MountAtResult.launched.app, cas)
								end)
							end
						})
						local Text: string = `{cas.route} ({cas.open}, {value2.name}{value1.suffix})`
						expectNoOverflow(MountAtResult, MountAtResult.holder, Text, `RobloxCoreScripts: {cas.route} ({cas.open}) at {value2.size.X}{value1.suffix}`)
						expectWindow(MountAtResult, RunLayoutFramesResult, cas, Text, 0)
					end
					
					Count += 1
					
					if (Count - 1) % 3 + 1 == 3 then
						ItFunction(Message2, function()
							-- upvalues: v125 (copy)
							v125()
						end)
					end
				end
			end
		end
	end
	local cas4 = nil
	local v7 = nil
	
	for _, cas3 in RobloxCoreScriptsCasesModule.cases do
		if cas3.open == "push" then
			local IsCaseSelected = nil
			if RouteSelectionModule.isCaseSelected(cas3) then
				IsCaseSelected = true
			elseif cas3.open == "push" then
				v7 = nil
				
				for _, cas1 in RobloxCoreScriptsCasesModule.cases do
					if cas1.open == "push" and cas1.route ~= cas3.route then
						v7 = cas1
						break
					end
				end
				IsCaseSelected = v7 ~= nil and RouteSelectionModule.isCaseSelected(v7)
			else
				IsCaseSelected = false
			end
			if IsCaseSelected then
				cas4 = cas3
				break
			end
		end
	end
	if cas4 ~= nil then
		local function v126()
			-- upvalues: v1 (upval), mountAt (upval), expectWindow (upval), cas4 (copy), RunLayoutFramesFunction (upval), StepFrameModule (upval), ActFunction (upval), open (upval)
			v1 = 58
			local MountAtResult = mountAt(Vector2.new(1000, 700))
			expectWindow(MountAtResult, RunLayoutFramesFunction(MountAtResult.holder, {
				shouldIncludeHidden = nil,
				waitFrame = StepFrameModule,
				step = function()
					-- upvalues: ActFunction (upval), open (upval), MountAtResult (copy), cas4 (copy)
					ActFunction(function()
						-- upvalues: open (upval), MountAtResult (upval), cas4 (upval)
						open(MountAtResult.launched.app, cas4)
					end)
				end
			}), cas4, `{cas4.route} (push, 1000x700, top inset 58)`, 58)
		end
		
		Count += 1
		
		if (Count - 1) % 3 + 1 == 3 then
			ItFunction("a pushed page opens its window below the top inset (1000x700, top inset 58)", function()
				-- upvalues: v126 (copy)
				v126()
			end)
		end
	end
	local GetFunction = require(Parent.AppShell.transientRequestsOf).get
	local WaitForStableCanvasModule = require(Parent.Dev.HostDev.waitForStableCanvas)
	
	local _ = function(p9, Callback)
		-- upvalues: RouteSelectionModule (upval), RobloxCoreScriptsCasesModule (upval), Count (upval), ItFunction (upval)
		if RouteSelectionModule.isSelected("RoseSideSheet") or RouteSelectionModule.isInitialSelectedFor(RobloxCoreScriptsCasesModule.initial) then
			local function v161()
				-- upvalues: Callback (copy)
				Callback()
			end
			
			Count += 1
			
			if (Count - 1) % 3 + 1 == 3 then
				ItFunction(p9, function()
					-- upvalues: v161 (copy)
					v161()
				end)
			end
		end
	end
	
	for _, value in {
		list[1],
		list[2],
		{ name = "short 900x360", size = Vector2.new(900, 360) }
	} do
		local Message: string = `the open NavigationDrawer has no overflow and scrolls to its last row ({value.name})`
		
		local function v130()
			-- upvalues: mountAt (upval), value (copy), GetFunction (copy), RuntimeHostModule (upval), ActFunction (upval), ExpectFunction (upval), TestIdEndingWithFunction (upval), FindScrollBodyFunction (upval), WaitForLayoutModule (upval), FindOverflowModule (upval), describeHits (upval), WaitForStableCanvasModule (copy), StepFrameModule (upval), ScrollReachFunction (upval), ScrollToEndFunction (upval)
			local MountAtResult = mountAt(value.size)
			local GetResult = GetFunction(RuntimeHostModule.getRuntimeHost())
			
			if GetResult == nil then
				error("the shell registers its transient requests with the host")
			end
			ActFunction(function()
				-- upvalues: GetResult (copy)
				GetResult.showDrawer("conformance")
			end)
			ExpectFunction(GetResult.drawerOpen(false)).toBe(true)
			local NavigationDrawerPanel = TestIdEndingWithFunction(MountAtResult.holder, "NavigationDrawerPanel")
			
			if NavigationDrawerPanel == nil then
				error("the shell draws no NavigationDrawerPanel after showDrawer")
			end
			local ScrollBody = FindScrollBodyFunction(NavigationDrawerPanel)
			
			if ScrollBody == nil then
				error("the open drawer has no scrolling body")
			end
			local DrawerName: string = `drawer ({value.name})`
			WaitForLayoutModule(MountAtResult.holder)
			local DescribeHitsResult = describeHits((FindOverflowModule(ScrollBody)))
			
			if #DescribeHitsResult > 0 then
				error(`{DrawerName}: {#DescribeHitsResult} layout hits:\n{table.concat(DescribeHitsResult, "\n")}`)
			end
			WaitForStableCanvasModule(ScrollBody, StepFrameModule, { requireContent = false })
			ExpectFunction(ScrollReachFunction(ScrollBody).isCanvasCoveringContent).toBe(true)
			ScrollToEndFunction(ScrollBody)
			WaitForLayoutModule(MountAtResult.holder)
			ExpectFunction(ScrollBody.AbsoluteCanvasSize.Y <= ScrollBody.CanvasPosition.Y + ScrollBody.AbsoluteWindowSize.Y + 1).toBe(true)
		end
		
		if RouteSelectionModule.isSelected("RoseSideSheet") or RouteSelectionModule.isInitialSelectedFor(RobloxCoreScriptsCasesModule.initial) then
			local function v111()
				-- upvalues: v130 (copy)
				v130()
			end
			
			Count += 1
			
			if (Count - 1) % 3 + 1 == 3 then
				ItFunction(Message, function()
					-- upvalues: v111 (copy)
					v111()
				end)
			end
		end
	end
end)