local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.isolateModules(function()
	-- upvalues: Parent (copy)
	require(Parent.SignalsReact)
end)
local SignalsReactUseMutableSource = game:SetFastFlagForTesting("SignalsReactUseMutableSource", true)
AfterAllFunction(function()
	-- upvalues: SignalsReactUseMutableSource (copy)
	game:SetFastFlagForTesting("SignalsReactUseMutableSource", SignalsReactUseMutableSource)
end)
Jest.mock(Parent.Adaptivity.Display.createSafeAreaInsets, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal({ left = 0, top = 0, right = 0, bottom = 0 }), function() end
	end
end)
Jest.mock(Parent.Adaptivity.Display.createStatusBarHeight, function()
	-- upvalues: Parent (copy)
	local SignalsModule = require(Parent.Signals)
	
	return function()
		-- upvalues: SignalsModule (copy)
		return SignalsModule.createSignal(0), function() end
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
local v1 = nil
Jest.mock(Parent.Foundation, function()
	-- upvalues: Jest (copy), Parent (copy), v1 (ref)
	local RequireActualResult = Jest.requireActual(Parent.Foundation)
	local TypedReactModule = require(Parent.TypedReact.TypedReact)
	
	return (setmetatable({
		FoundationProvider = function(Tbl)
			-- upvalues: v1 (upval), TypedReactModule (copy), RequireActualResult (copy)
			local Copy = table.clone(Tbl)
			Copy.overlayGui = Copy.overlayGui or v1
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
local OverlayStyleLinkModule = require(Parent.Dev.AppShellDev.View.React.OverlayStyleLink)
local v2 = require(Parent.Dev.AppShellDev.View.React.createRenderCounter)()
Jest.mock(Parent.DevPages.DevPages, function()
	-- upvalues: v2 (copy), Jest (copy), Parent (copy)
	return v2.wrapRegistry((Jest.requireActual(Parent.DevPages.DevPages)))
end)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DiffLayoutFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).diffLayout
local FakeRuntimeHostsWithDisplayModule: (any) -> () = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local TestIdEndingWithFunction = require(Parent.Dev.LayoutCoreDev.layoutQueries).testIdEndingWith
local FoundationModule = require(Parent.Foundation)
local SetRuntimeHostFunction = require(Parent.Host.RuntimeHost).setRuntimeHost
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateTestRobloxAppHostModule = require(Parent.RobloxAppHost.createTestRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local CreateAppModule = require(Parent.UniversalAppRoot.createApp)
local AppModule = require(Parent.UniversalAppRoot.View.React.App)
local DevPagesModule = require(Parent.DevPages.DevPages)
local DevPagesStringsModule = require(Parent.DevPages.DevPagesStrings)
local ActFunction = ReactTestingLibraryModule.act
local _Vector2 = Vector2.new(1200, 800)
local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()

local function createHost(p1)
	-- upvalues: DefaultHostFlagsModuleResult (copy), RecordedFixturesModule (copy), DevPagesModule (copy), CreateTestDisplayStoreModule (copy), _Vector2 (ref), CreateTestRobloxAppHostModule (copy)
	local Copy = table.clone(p1 or {})
	Copy.flags = DefaultHostFlagsModuleResult
	Copy.transport = nil
	Copy.fixtures = Copy.fixtures or RecordedFixturesModule(DevPagesModule)
	
	function Copy.createDisplayStore()
		-- upvalues: CreateTestDisplayStoreModule (upval), _Vector2 (upval)
		return CreateTestDisplayStoreModule({
			viewport = _Vector2,
			guiService = game:GetService("GuiService")
		})
	end
	
	return (CreateTestRobloxAppHostModule(Copy))
end

local function launch()
	-- upvalues: createHost (copy), SetRuntimeHostFunction (copy), GetLocalizationStoreFunction (copy), DevPagesStringsModule (copy), AwaitFontsPreloadedModule (copy), CreateAppModule (copy), Parent (copy), TypedReactModule (copy), AppModule (copy)
	local Host = createHost({})
	SetRuntimeHostFunction(Host)
	GetLocalizationStoreFunction().registerSource("pages", DevPagesStringsModule.load)
	AwaitFontsPreloadedModule(Host.getDisplayStore(), Host)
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

local List = {}
local List1 = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), List1 (copy), SetRuntimeHostFunction (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		pcall(value.launched.destroy)
	end
	table.clear(List)
	
	for _, value1 in List1 do
		value1:Destroy()
	end
	table.clear(List1)
	SetRuntimeHostFunction(nil)
end)
FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function mountAt(Vector)
	-- upvalues: _Vector2 (ref), List1 (copy), v1 (ref), launch (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), OverlayStyleLinkModule (copy), List (copy)
	_Vector2 = Vector
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List1, ScreenGui)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(Vector.X, Vector.Y)
	Frame.BackgroundTransparency = 1
	Frame.ClipsDescendants = true
	Frame.Parent = ScreenGui
	v1 = Frame
	local LaunchResult = launch()
	local config = {
		launched = LaunchResult,
		holder = Frame,
		result = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame }, {
			OverlayStyleLink = TypedReactModule.createElement(OverlayStyleLinkModule, { overlay = Frame }),
			Root = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(Vector.X, Vector.Y)
			}, { App = LaunchResult.element })
		}), { container = Frame })
	}
	table.insert(List, config)
	
	return config
end

local function _(p1, TestId)
	for _, value in p1.byInstance do
		if value.testId == TestId then
			return value
		end
	end
	return nil
end

local function advance(p2, p3)
	-- upvalues: RunLayoutFramesFunction (copy), ActFunction (copy), TestIdEndingWithFunction (copy)
	return RunLayoutFramesFunction(p2.holder, {
		maxFrames = 30,
		step = function()
			-- upvalues: ActFunction (upval), p3 (copy)
			ActFunction(p3)
		end,
		deliver = function(): number
			-- upvalues: ActFunction (upval)
			ActFunction(function() end)
			
			return 0
		end,
		tick = function(): boolean
			-- upvalues: TestIdEndingWithFunction (upval), p2 (copy)
			local SurfaceMockListPage = TestIdEndingWithFunction(p2.holder, "Surface-MockListPage")
			
			return SurfaceMockListPage == nil or not SurfaceMockListPage.Visible
		end
	})
end

local _ = function(p2, p3): string
	local From = p3.from
	local To = p3.to
	
	return `frame {p2}: {string.match(p3.path, "/List/ScrollingFrame/(.*)$") or p3.path} ({From.x},{From.y} {From.width}x{From.height}) -> ({To.x},{To.y} {To.width}x{To.height})`
end

local PlatformFlagsAllOnProbe, PlatformFlagsAllOnProbe2 = require(Parent.PlatformFlags.readFlagByName)("PlatformFlagsAllOnProbe")

if not PlatformFlagsAllOnProbe then
	error("PlatformFlagsAllOnProbe is not readable: the flag mode cannot be told")
end
local IsPlatformFlagsAllOnProbe = PlatformFlagsAllOnProbe2 == true
DescribeFunction("a List page's first visible frame", function()
	-- upvalues: IsPlatformFlagsAllOnProbe (copy), ItFunction (copy), mountAt (copy), RunLayoutFramesFunction (copy), advance (copy), DiffLayoutFunction (copy), ExpectFunction (copy), v2 (copy), ReactTestingLibraryModule (copy)
	for _, value in {
		{
			name = "compact 500x900",
			size = Vector2.new(500, 900),
			reads = if IsPlatformFlagsAllOnProbe then 9 else 6
		},
		{
			name = "medium 1000x800",
			size = Vector2.new(1000, 800),
			reads = if IsPlatformFlagsAllOnProbe then 10 else 6
		},
		{
			name = "wide 1200x800",
			size = Vector2.new(1200, 800),
			reads = if IsPlatformFlagsAllOnProbe then 8 else 5
		}
	} do
		ItFunction(`MockListPage pushed has no drawn element moving after its first drawn frame ({value.name})`, function()
			-- upvalues: mountAt (upval), value (copy), RunLayoutFramesFunction (upval), advance (upval), DiffLayoutFunction (upval), ExpectFunction (upval)
			local MountAtResult = mountAt(value.size)
			RunLayoutFramesFunction(MountAtResult.holder, { maxFrames = 30 })
			local AdvanceResult = advance(MountAtResult, function()
				-- upvalues: MountAtResult (copy)
				MountAtResult.launched.app.shell.commands.navigate("MockListPage")
			end)
			local v3 = nil
			local v4 = nil
			
			for i, frame in AdvanceResult.frames do
				v4 = nil
				
				for _, value1 in frame.byInstance do
					if value1.testId == "Surface-MockListPage" then
						v4 = value1
						break
					end
				end
				if v4 ~= nil then
					v3 = i
					break
				end
			end
			if v3 == nil then
				error(`the entry was never drawn in {AdvanceResult.frameCount} frames (settled in frames: {tostring(AdvanceResult.settledInFrames)})`)
			end
			local List = {}
			
			for i1 = v3, AdvanceResult.frameCount do
				local Frame = AdvanceResult.frames[i1]
				
				if Frame ~= AdvanceResult.settled then
					for _, value2 in DiffLayoutFunction(Frame, AdvanceResult.settled, "instance") do
						local From = value2.from
						local To = value2.to
						table.insert(List, `frame {i1}: {string.match(value2.path, "/List/ScrollingFrame/(.*)$") or value2.path} ({From.x},{From.y} {From.width}x{From.height}) -> ({To.x},{To.y} {To.width}x{To.height})`)
					end
				end
			end
			local Message: string = if #List > 0 then `{#List} drawn elements moved after the first drawn frame:\n{table.concat(List, "\n")}` else "none"
			local List1 = {}
			local v5 = nil
			
			for i2, frame1 in AdvanceResult.frames do
				v5 = nil
				
				for _, value3 in frame1.byInstance do
					if value3.testId == "Surface-MockListPage" then
						v5 = value3
						break
					end
				end
				table.insert(List1, `read {i2}: {if v5 == nil then "not drawn" else `{v5.width}x{v5.height}`}`)
			end
			if Message ~= "none" or value.reads < v3 then
				error(`moved: {Message}\nfirst drawn at read {v3}, bound {value.reads}\nper frame:\n{table.concat(List1, "\n")}`)
			end
			ExpectFunction(Message).toBe("none")
		end)
	end
	ItFunction("back to the retained MockListPage keeps it drawn on every frame and draws it no more often than main", function()
		-- upvalues: mountAt (upval), RunLayoutFramesFunction (upval), advance (upval), v2 (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local MountAtResult = mountAt(Vector2.new(500, 900))
		RunLayoutFramesFunction(MountAtResult.holder, { maxFrames = 30 })
		local Commands = MountAtResult.launched.app.shell.commands
		advance(MountAtResult, function()
			-- upvalues: Commands (copy)
			Commands.navigate("MockListPage")
		end)
		local v6 = nil
		
		for i, value in v2.mounted() do
			if value == "MockListPage" then
				v6 = i
			end
		end
		if v6 == nil then
			error("MockListPage is not mounted after its push")
		end
		local v7 = v6
		RunLayoutFramesFunction(MountAtResult.holder, {
			maxFrames = 30,
			step = function()
				-- upvalues: ReactTestingLibraryModule (upval), Commands (copy)
				ReactTestingLibraryModule.act(function()
					-- upvalues: Commands (upval)
					Commands.navigate("MockPageDetail")
				end)
			end
		})
		local RendersResult = v2.renders(v7)
		local RunLayoutFramesResult = RunLayoutFramesFunction(MountAtResult.holder, {
			maxFrames = 30,
			step = function()
				-- upvalues: ReactTestingLibraryModule (upval), Commands (copy)
				ReactTestingLibraryModule.act(function()
					-- upvalues: Commands (upval)
					Commands.goBack()
				end)
			end
		})
		local HiddenFrames = {}
		local v8 = nil
		
		for i1, frame in RunLayoutFramesResult.frames do
			v8 = nil
			
			for _, value1 in frame.byInstance do
				if value1.testId == "Surface-MockListPage" then
					v8 = value1
					break
				end
			end
			if v8 == nil then
				table.insert(HiddenFrames, i1)
			end
		end
		local RendersResultDelta = v2.renders(v7) - RendersResult
		ExpectFunction({
			hiddenFrames = HiddenFrames,
			withinMain = RendersResultDelta <= 1,
			popRenders = RendersResultDelta
		}).toEqual({
			withinMain = true,
			hiddenFrames = {},
			popRenders = RendersResultDelta
		})
	end)
end)