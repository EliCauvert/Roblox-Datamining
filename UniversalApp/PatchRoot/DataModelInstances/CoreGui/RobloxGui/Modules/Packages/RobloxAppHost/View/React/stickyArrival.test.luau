local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local config = { left = 0, top = 0, right = 0, bottom = 0 }
local t = {}
local v1 = nil
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy), config (copy), t (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy), config (upval), t (upval)
		local Signal, Signal2 = SignalsModule.createSignal(config)
		
		local function onChange()
			-- upvalues: Signal2 (copy), config (upval)
			Signal2(config)
		end
		
		t[onChange] = true
		
		return Signal, function()
			-- upvalues: t (upval), onChange (copy)
			t[onChange] = nil
		end
	end
end)
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local UseColorModeModule = require(Parent.DesignTokens.View.React.useColorMode)
local UseDeviceModule = require(Parent.Adaptivity.View.React.useDevice)
local UseFoundationPreferencesModule = require(Parent.Adaptivity.View.React.useFoundationPreferences)
local PageFixturesModule = require(Parent.PageFixtures.PageFixtures)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local CoreGui = game:GetService("CoreGui")
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
local List = {}
BeforeEachFunction(function()
	-- upvalues: v1 (ref), CreateFakeInputStoreModule (copy)
	v1 = CreateFakeInputStoreModule()
end)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function ScaledFoundationProvider(p1)
	-- upvalues: UseColorModeModule (copy), UseDeviceModule (copy), UseFoundationPreferencesModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
		theme = UseColorModeModule(),
		device = UseDeviceModule(),
		preferences = UseFoundationPreferencesModule()
	}, p1.children)
end

local function _(Text: string): string
	return (string.gsub(string.gsub(Text, "^%a+://[^/]*", ""), "%?.*$", ""))
end

local function frameSentinel()
	-- upvalues: CoreGui (copy), List (copy)
	local RobloxGui = CoreGui:WaitForChild("RobloxGui")
	local StickyArrivalSentinel = Instance.new("Frame")
	StickyArrivalSentinel.Name = "StickyArrivalSentinel"
	StickyArrivalSentinel.BackgroundTransparency = 1
	StickyArrivalSentinel.Size = UDim2.fromOffset(0, 0)
	StickyArrivalSentinel.Parent = RobloxGui
	local _ = StickyArrivalSentinel.AbsoluteSize
	table.insert(List, function()
		-- upvalues: StickyArrivalSentinel (copy)
		StickyArrivalSentinel:Destroy()
	end)
	
	return StickyArrivalSentinel
end

local function onScreen(Frame, ScreenGui): boolean
	local Parent = Frame
	while Parent ~= nil and Parent ~= ScreenGui do
		local Success, Result = pcall(function()
			-- upvalues: Parent (ref)
			return Parent.Visible
		end)
		
		if Success and Result == false then
			return false
		end
		Parent = Parent.Parent
	end
	return true
end

local function hasText(p1): boolean
	return p1 ~= ""
end

local function read(p1, p2)
	-- upvalues: onScreen (copy), hasText (copy)
	for _, Frame in p1.queryAllByTestId("PageScroller") do
		if onScreen(Frame, p2) then
			local Y = Frame.AbsolutePosition.Y
			local NewY = Y + Frame.AbsoluteSize.Y
			local Smallest: number? = nil
			
			for _, Frame1 in p1.queryAllByText(hasText, {}) do
				if Frame1:IsDescendantOf(Frame) and onScreen(Frame1, p2) then
					local Y1: number = Frame1.AbsolutePosition.Y
					
					if Y <= Y1 and Y1 < NewY then
						if Smallest == nil then
							Smallest = Y1
						else
							Smallest = math.min(Smallest, Y1)
						end
					end
				end
			end
			local Sticky = false
			
			for _, value in p1.queryAllByTestId("PageStickyBackground") do
				if onScreen(value, p2) then
					Sticky = true
				end
			end
			return { scroller = Y, firstRow = Smallest, sticky = Sticky }
		end
	end
	return nil
end

local function nextFrame(Object, RenderResult, ScreenGui)
	-- upvalues: read (copy), WaitUntilModule (copy)
	local v2 = nil
	local Flag = false
	local Connection = Object:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: Flag (ref), v2 (ref), read (upval), RenderResult (copy), ScreenGui (copy)
		if not Flag then
			Flag = true
			v2 = read(RenderResult, ScreenGui)
		end
	end)
	Object.Size = UDim2.fromOffset(if Object.Size.X.Offset == 0 then 1 else 0, 0)
	WaitUntilModule(function()
		-- upvalues: Flag (ref)
		return Flag
	end, "the frame sentinel laid out", 3)
	Connection:Disconnect()
	
	return v2
end

DescribeFunction("the Charts view's arrival", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flags (copy), AwaitFontsPreloadedModule (copy), RecordedFixturesModule (copy), PageFixturesModule (copy), CoreGui (copy), frameSentinel (copy), CreateAppModule (copy), Parent (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), ScaledFoundationProvider (copy), AppModule (copy), List (copy), WaitForLayoutModule (copy), nextFrame (copy), ExpectFunction (copy), onScreen (copy)
	for _, value in { 1200, 500 } do
		ItFunction(`land in one settled frame at {value}: the first content frame is the settled frame`, function()
			-- upvalues: value (copy), Callback (upval), Flags (upval), AwaitFontsPreloadedModule (upval), RecordedFixturesModule (upval), PageFixturesModule (upval), CoreGui (upval), frameSentinel (upval), CreateAppModule (upval), Parent (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), ScaledFoundationProvider (upval), AppModule (upval), List (upval), WaitForLayoutModule (upval), nextFrame (upval), ExpectFunction (upval), onScreen (upval)
			local _Vector2 = Vector2.new(value, 700)
			local CallbackResult, CallbackResult2 = Callback({
				viewport = _Vector2,
				orientation = Enum.ScreenOrientation.LandscapeLeft
			}, { flags = Flags })
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			local RecordedFixturesModuleResult = RecordedFixturesModule(PageFixturesModule)
			CallbackResult.respond(function(p3)
				-- upvalues: RecordedFixturesModuleResult (copy)
				local RecordedFixturesModuleResultEntry = RecordedFixturesModuleResult[string.gsub(string.gsub(p3.url, "^%a+://[^/]*", ""), "%?.*$", "")]
				
				return if RecordedFixturesModuleResultEntry then {
					ok = RecordedFixturesModuleResultEntry.status < 400,
					status = RecordedFixturesModuleResultEntry.status,
					body = RecordedFixturesModuleResultEntry.body,
					headers = {}
				} else { ok = true, status = 200, body = "", headers = {} }
			end)
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = CoreGui
			local FrameSentinelResult = frameSentinel()
			local AppModule1 = CreateAppModule({
				sduiRegistrations = require(Parent.AppSdui.View.React.registerAppSdui),
				registry = require(Parent.Pages.PagesRoot),
				pageStrings = require(Parent.Pages.PagesStrings)
			})
			local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(ScaledFoundationProvider, nil, {
				Root = TypedReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(_Vector2.X, _Vector2.Y)
				}, {
					App = TypedReactModule.createElement(AppModule, { app = AppModule1 })
				})
			}), { container = ScreenGui })
			table.insert(List, function()
				-- upvalues: ReactTestingLibraryModule (upval), AppModule1 (copy), CallbackResult2 (copy), ScreenGui (copy)
				ReactTestingLibraryModule.cleanup()
				AppModule1.destroy()
				CallbackResult2.destroy()
				ScreenGui:Destroy()
			end)
			WaitForLayoutModule(ScreenGui)
			local HoldResult = CallbackResult.hold()
			ReactTestingLibraryModule.act(function()
				-- upvalues: AppModule1 (copy)
				AppModule1.shell.commands.navigate("Games")
			end)
			
			for _ = 1, 3 do
				local NextFrameResult = nextFrame(FrameSentinelResult, RenderResult, ScreenGui)
				ExpectFunction(NextFrameResult == nil or NextFrameResult.sticky == false).toBe(true)
				
				for _, value1 in RenderResult.queryAllByTestId("PageStickyBackground") do
					ExpectFunction((onScreen(value1, ScreenGui))).toBe(false)
				end
			end
			ReactTestingLibraryModule.act(HoldResult)
			local List1 = {}
			
			for _ = 1, 10 do
				table.insert(List1, (nextFrame(FrameSentinelResult, RenderResult, ScreenGui)))
			end
			local Entry = List1[#List1]
			ExpectFunction(Entry.sticky).toBe(false)
			ExpectFunction(Entry.firstRow).never.toBeNil()
			
			for Index, Read in List1 do
				ExpectFunction({ index = Index, read = Read }).toEqual({ index = Index, read = Entry })
			end
		end)
	end
end)