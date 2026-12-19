local Parent = script:FindFirstAncestor("TemplateConformance").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateSettleModule = require(Parent.Dev.HostDev.createSettle)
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
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local DevPagesModule = require(Parent.DevPages.DevPages)
local ActFunction = ReactTestingLibraryModule.act
local List = {}
local List1 = {}
local Size = ({
	{ name = "compact 500x900", size = Vector2.new(500, 900) },
	{ name = "wide 1200x800", size = Vector2.new(1200, 800) }
})[2].size
local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())

local function createRobloxAppHost(p1)
	-- upvalues: AllOnHostFlagsModuleResult (copy), RecordedFixturesModule (copy), DevPagesModule (copy), CreateTestDisplayStoreModule (copy), Size (ref), List1 (copy), CreateTestRobloxAppHostModule (copy), List (copy)
	local Copy = table.clone(p1 or {})
	Copy.flags = AllOnHostFlagsModuleResult
	Copy.transport = nil
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(DevPagesModule)
	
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
	-- upvalues: createRobloxAppHost (copy), RuntimeHostModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), TypedReactModule (copy), AppModule (copy)
	local RobloxAppHost = createRobloxAppHost({})
	RuntimeHostModule.setRuntimeHost(RobloxAppHost)
	AwaitFontsPreloadedModule(RobloxAppHost.getDisplayStore(), RobloxAppHost)
	local AppModule1 = CreateAppModule({
		sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
		registry = require(Parent.DevPages.DevPagesRoot),
		pageStrings = require(Parent.DevPages.DevPagesStrings)
	})
	
	return {
		app = AppModule1,
		element = TypedReactModule.createElement(AppModule, { app = AppModule1 }),
		destroy = AppModule1.destroy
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

local XOffsets = {
	320, 400, 499, 500, 501, 600, 720, 840, 960, 1199, 1200, 1201, 1440, 1600,
	1920, 2400
}
local Callback1 = CreateSettleModule(ReactTestingLibraryModule.waitFor)
local SetTestPreferredTextSizeModule = require(Parent.Dev.AdaptivityDev.setTestPreferredTextSize)
local list = {
	{
		name = "the default text size",
		size = nil,
		isPaneOpen = false
	},
	{
		name = "the Largest text size",
		isPaneOpen = false,
		size = Enum.PreferredTextSize.Largest
	},
	{
		name = "the support pane open",
		size = nil,
		isPaneOpen = true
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

local function testIdOf(Frame): string?
	for _, tag in game:GetService("CollectionService"):GetTags(Frame) do
		if string.sub(tag, 1, 12) == "data-testid=" then
			return (string.sub(tag, 13))
		end
	end
	return nil
end

local function isVisibleIn(Gui, Gui1): boolean
	local Gui2 = Gui1
	while Gui2 ~= nil and Gui2 ~= Gui do
		if Gui2:IsA("GuiObject") and not Gui2.Visible then
			return false
		end
		Gui2 = Gui2.Parent
	end
	return true
end

local function findIn(Holder, Callback)
	-- upvalues: testIdOf (copy), isVisibleIn (copy)
	for _, Gui in Holder:GetDescendants() do
		if Gui:IsA("GuiObject") then
			local TestIdOfResult = testIdOf(Gui)
			
			if TestIdOfResult ~= nil and Callback(TestIdOfResult) and isVisibleIn(Holder, Gui) then
				return Gui
			end
		end
	end
	return nil
end

local function shownHeaders(Holder)
	-- upvalues: testIdOf (copy), isVisibleIn (copy)
	local List = {}
	
	for _, Gui in Holder:GetDescendants() do
		local TestIdOfResult = if Gui:IsA("GuiObject") then testIdOf(Gui) else nil
		
		if TestIdOfResult ~= nil and string.sub(TestIdOfResult, 1, 10) == "HeaderKey-" and isVisibleIn(Holder, Gui) then
			table.insert(List, { key = string.sub(TestIdOfResult, 11), frame = Gui })
		end
	end
	return List
end

local function _(Frame: Frame, Frame1: Frame): boolean
	local AbsolutePosition = Frame.AbsolutePosition
	local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize
	local AbsolutePosition1 = Frame1.AbsolutePosition
	local NewAbsolutePosition1 = Frame1.AbsolutePosition + Frame1.AbsoluteSize
	
	return AbsolutePosition.X < NewAbsolutePosition1.X and (AbsolutePosition1.X < NewAbsolutePosition.X and AbsolutePosition.Y < NewAbsolutePosition1.Y) and AbsolutePosition1.Y < NewAbsolutePosition.Y
end

local _ = function(p2)
	return if p2 == "leadingAction" then "--foundation-header-bar--actions" else p2
end

local function expectHeaderFit(p2, XOffset, Key, Frame)
	-- upvalues: findIn (copy)
	local HeaderFitOfResult = p2.headerFitOf(Key)
	local In = findIn(Frame, function(Text: string): boolean
		return string.sub(Text, -23) == "--foundation-header-bar"
	end)
	
	if In == nil then
		error(`{XOffset} {Key}: no visible header row`)
	end
	local AbsolutePosition = In.AbsolutePosition
	local NewAbsolutePosition = AbsolutePosition + In.AbsoluteSize
	local List = {}
	
	for _, item in HeaderFitOfResult.items do
		if item.drawn then
			local In1 = findIn(Frame, function(FoundationHeaderBarActions): boolean
				-- upvalues: item (copy)
				local Id = item.id
				
				return FoundationHeaderBarActions == (if Id == "leadingAction" then "--foundation-header-bar--actions" else Id)
			end)
			
			if In1 == nil then
				error(`{XOffset} {Key}: "{item.id}" is predicted drawn but no visible GuiObject has that test id`)
			end
			local Widths = item.widths
			local X = In1.AbsoluteSize.X
			
			if Widths.min > X or X > Widths.max then
				error(`{XOffset} {Key}: "{item.id}" is {X} wide, predicted {Widths.min} to {Widths.max}`)
			end
			local AbsolutePosition1 = In1.AbsolutePosition
			local NewAbsolutePosition1 = AbsolutePosition1 + In1.AbsoluteSize
			
			if AbsolutePosition1.X < AbsolutePosition.X or AbsolutePosition1.Y < AbsolutePosition.Y or NewAbsolutePosition.X < NewAbsolutePosition1.X or NewAbsolutePosition.Y < NewAbsolutePosition1.Y then
				error(`{XOffset} {Key}: "{item.id}" leaves the header row`)
			end
			table.insert(List, { id = item.id, frame = In1 })
		end
	end
	for i = 1, #List do
		for i1 = i + 1, #List do
			local Frame1 = List[i].frame
			local Frame2 = List[i1].frame
			local AbsolutePosition2 = Frame1.AbsolutePosition
			local NewAbsolutePosition2 = Frame1.AbsolutePosition + Frame1.AbsoluteSize
			local AbsolutePosition21 = Frame2.AbsolutePosition
			local NewAbsolutePosition21 = Frame2.AbsolutePosition + Frame2.AbsoluteSize
			
			if AbsolutePosition2.X < NewAbsolutePosition21.X and (AbsolutePosition21.X < NewAbsolutePosition2.X and (AbsolutePosition2.Y < NewAbsolutePosition21.Y and AbsolutePosition21.Y < NewAbsolutePosition2.Y)) then
				error(`{XOffset} {Key}: "{List[i].id}" overlaps "{List[i1].id}"`)
			end
		end
	end
end

local _ = function(p3)
	-- upvalues: findIn (copy)
	return (findIn(p3, function(p4): boolean
		return p4 == "SupportPane"
	end))
end

DescribeFunction("AppFrameworkDemo header fit", function()
	-- upvalues: list (copy), ItFunction (copy), Callback (ref), SetTestPreferredTextSizeModule (copy), mountAt (copy), XOffsets (copy), ActFunction (copy), Callback1 (copy), shownHeaders (copy), ExpectFunction (copy), findIn (copy), expectHeaderFit (copy)
	for _, value in list do
		ItFunction(`draws every shown header as the resolver predicts at every width at {value.name}`, function()
			-- upvalues: value (copy), Callback (upval), SetTestPreferredTextSizeModule (upval), mountAt (upval), XOffsets (upval), ActFunction (upval), Callback1 (upval), shownHeaders (upval), ExpectFunction (upval), findIn (upval), expectHeaderFit (upval)
			if value.size ~= nil then
				Callback = SetTestPreferredTextSizeModule(value.size)
			end
			local MountAtResult = mountAt(Vector2.new(XOffsets[1], 900))
			local Count = 0
			
			for _, xOffset in XOffsets do
				local _Vector2 = Vector2.new(xOffset, 900)
				local LandscapeLeft = if xOffset > 900 then Enum.ScreenOrientation.LandscapeLeft else Enum.ScreenOrientation.Portrait
				ActFunction(function()
					-- upvalues: MountAtResult (copy), xOffset (copy), _Vector2 (copy), LandscapeLeft (copy), value (upval)
					MountAtResult.root.Size = UDim2.fromOffset(xOffset, 900)
					MountAtResult.holder.Size = UDim2.fromOffset(xOffset, 900)
					MountAtResult.store.setViewportSize(_Vector2, LandscapeLeft)
					
					if value.isPaneOpen then
						MountAtResult.launched.app.shell.layoutMode.setSupportPaneMode("normal")
					end
				end)
				Callback1(function()
					-- upvalues: shownHeaders (upval), MountAtResult (copy), ExpectFunction (upval), value (upval), findIn (upval), expectHeaderFit (upval), xOffset (copy), Count (ref)
					local ShownHeadersResult = shownHeaders(MountAtResult.holder)
					ExpectFunction(#ShownHeadersResult).toBeGreaterThan(0)
					
					if value.isPaneOpen then
						local In = findIn(MountAtResult.holder, function(p3): boolean
							return p3 == "SupportPane"
						end)
						
						if In == nil or In.AbsoluteSize.X <= 0 then return end
					end
					for _, value1 in ShownHeadersResult do
						expectHeaderFit(MountAtResult, xOffset, value1.key, value1.frame)
					end
					Count += 1
				end)
			end
			if not value.isPaneOpen then
				ExpectFunction(Count).toBe(#XOffsets)
			end
		end)
	end
end)