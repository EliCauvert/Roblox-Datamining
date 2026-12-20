local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local CreateViewportOverlayModule = require(Parent.Dev.LayoutCoreDev.createViewportOverlay)
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local ShellFrameTestIdsModule = require(Parent.Dev.AppShellDev.shellFrameTestIds)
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
local RobloxCoreScriptsPagesModule = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPages)
local ActFunction = ReactTestingLibraryModule.act
local List = {}
local List1 = {}
local Size = ({
	{ name = "compact 500x900", size = Vector2.new(500, 900) },
	{ name = "wide 1200x800", size = Vector2.new(1200, 800) }
})[2].size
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
	-- upvalues: createRobloxAppHost (copy)
	return function(p1)
		-- upvalues: createRobloxAppHost (upval)
		return (createRobloxAppHost(p1))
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

local function mountAt(Vector, p1)
	-- upvalues: Size (ref), List3 (copy), v2 (ref), launch (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), List1 (copy), ReactTestingLibraryModule (copy), List2 (copy)
	Size = Vector
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List3, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Vector.X, Vector.Y)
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
			Size = UDim2.fromOffset(Vector.X, Vector.Y)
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

local list = {
	400, 500, 800, 1200, 1600, 1920, 2400
}
local StepFrameModule = CreateStepFrameModule(ActFunction)
local LayoutComparisonModule = require(script.Parent.Parent.Parent.react.LayoutComparison)
LayoutComparisonModule.UNFIXED_CONTAINERS["ShellFoundationContainer.HeaderBar"] = nil
local List4 = {}
AfterEachFunction(function()
	-- upvalues: List4 (copy)
	for _, value in List4 do
		value:Destroy()
	end
	table.clear(List4)
end)

local function _(Vector): string
	return `{math.round(Vector.x)},{math.round(Vector.y)} {math.round(Vector.width)}x{math.round(Vector.height)}`
end

local _ = function(Vector, Vector1): boolean
	return Vector.x == Vector1.x and (Vector.y == Vector1.y and Vector.width == Vector1.width) and Vector.height == Vector1.height
end

local function isInSupportSurface(p2, p3, Ancestor): boolean
	local Parent = p3.Parent
	while Parent ~= nil and Parent ~= Ancestor do
		local ByInstanceEntry = p2.byInstance[Parent]
		local TestId = if ByInstanceEntry == nil then nil else ByInstanceEntry.testId
		
		if TestId ~= nil and string.sub(TestId, 1, 8) == "Surface-" then
			return true
		end
		Parent = Parent.Parent
	end
	return false
end

local function chromeEntries(WithoutUnfixedContainersResult)
	-- upvalues: ShellFrameTestIdsModule (copy), isInSupportSurface (copy)
	local List = {}
	
	for i, value in WithoutUnfixedContainersResult.byInstance do
		if value.testId ~= nil and ShellFrameTestIdsModule[value.testId] then
			table.insert(List, i)
		end
	end
	local List1 = {}
	local v4 = nil
	
	for i1, Entry in WithoutUnfixedContainersResult.byInstance do
		local IsShellFrameTestIdsModuleEntry: boolean = Entry.testId ~= nil and ShellFrameTestIdsModule[Entry.testId] == true
		v4 = false
		
		if not IsShellFrameTestIdsModuleEntry then
			for _, value1 in List do
				if WithoutUnfixedContainersResult.byInstance[value1].testId ~= "ContentPane" and i1:IsDescendantOf(value1) then
					v4 = not isInSupportSurface(WithoutUnfixedContainersResult, i1, value1)
					break
				end
			end
		end
		if Entry.isOnScreen and (IsShellFrameTestIdsModuleEntry or v4 and Entry.isSelfDrawing) then
			table.insert(List1, { entry = Entry, isRegion = IsShellFrameTestIdsModuleEntry })
		end
	end
	table.sort(List1, function(A, B): boolean
		return A.entry.path < B.entry.path
	end)
	
	return List1
end

DescribeFunction("RobloxCoreScripts chrome first frame", function()
	-- upvalues: ItFunction (copy), mountAt (copy), list (copy), CreateViewportOverlayModule (copy), ReactTestingLibraryModule (copy), List4 (copy), RunLayoutFramesFunction (copy), ActFunction (copy), StepFrameModule (copy), ExpectFunction (copy), LayoutComparisonModule (copy), chromeEntries (copy)
	ItFunction("mounts the app once so every sampled first frame draws styled", function()
		-- upvalues: mountAt (upval), list (upval)
		mountAt(Vector2.new(list[1], 900))
		task.wait()
	end)
	
	for _, value in list do
		ItFunction(`draws every shell chrome region on its first frame where it settles ({value} wide)`, function()
			-- upvalues: value (copy), CreateViewportOverlayModule (upval), ReactTestingLibraryModule (upval), List4 (upval), mountAt (upval), RunLayoutFramesFunction (upval), ActFunction (upval), StepFrameModule (upval), ExpectFunction (upval), LayoutComparisonModule (upval), chromeEntries (upval)
			local _Vector2 = Vector2.new(value, 900)
			local ViewportOverlayModule = CreateViewportOverlayModule(ReactTestingLibraryModule.document, _Vector2)
			table.insert(List4, ViewportOverlayModule.overlay)
			local MountAtResult = mountAt(_Vector2, {
				isRenderDeferred = true,
				overlay = ViewportOverlayModule.overlay
			})
			local Count = 0
			local RunLayoutFramesResult = RunLayoutFramesFunction(MountAtResult.holder, {
				step = function()
					-- upvalues: ActFunction (upval), MountAtResult (copy)
					ActFunction(MountAtResult.render)
				end,
				waitFrame = StepFrameModule,
				tick = function(): boolean
					-- upvalues: Count (ref), ViewportOverlayModule (copy)
					Count += 1
					
					if Count == 2 then
						ViewportOverlayModule.learnViewport()
					end
					return Count < 10
				end
			})
			ExpectFunction(RunLayoutFramesResult.isSettledInFrames).toBe(true)
			local WithoutUnfixedContainersResult = LayoutComparisonModule.withoutUnfixedContainers(RunLayoutFramesResult.frames[1])
			local WithoutUnfixedContainersResult1 = LayoutComparisonModule.withoutUnfixedContainers(RunLayoutFramesResult.settled)
			local List = {}
			local Count1 = 0
			
			for _, value1 in chromeEntries(WithoutUnfixedContainersResult1) do
				local Entry = value1.entry
				local ByInstanceEntry = WithoutUnfixedContainersResult.byInstance[Entry.instance]
				local TestId = Entry.testId or Entry.path
				Count1 += 1
				
				if ByInstanceEntry == nil or not ByInstanceEntry.isOnScreen then
					table.insert(List, `{value} {TestId} ({Entry.path}) not on screen on the first frame`)
				elseif value1.isRegion or ByInstanceEntry.isSelfDrawing then
					local ByInstanceEntryRect = ByInstanceEntry.rect
					local EntryRect = Entry.rect
					
					if ByInstanceEntryRect.x ~= EntryRect.x or (ByInstanceEntryRect.y ~= EntryRect.y or (ByInstanceEntryRect.width ~= EntryRect.width or ByInstanceEntryRect.height ~= EntryRect.height)) then
						local ByInstanceEntryRect1 = ByInstanceEntry.rect
						local Text: string = `{math.round(ByInstanceEntryRect1.x)},{math.round(ByInstanceEntryRect1.y)} {math.round(ByInstanceEntryRect1.width)}x{math.round(ByInstanceEntryRect1.height)}`
						local EntryRect1 = Entry.rect
						table.insert(List, `{value} {TestId} ({Entry.path}): first frame {Text}, settled {`{math.round(EntryRect1.x)},{math.round(EntryRect1.y)} {math.round(EntryRect1.width)}x{math.round(EntryRect1.height)}`}`)
					end
				else
					table.insert(List, `{value} {TestId} ({Entry.path}) not drawn on the first frame`)
				end
			end
			ExpectFunction(Count1).toBeGreaterThan(0)
			
			if #List > 0 then
				error(`{#List} chrome elements differ on the first frame:\n{table.concat(List, "\n")}`)
			end
		end)
	end
end)