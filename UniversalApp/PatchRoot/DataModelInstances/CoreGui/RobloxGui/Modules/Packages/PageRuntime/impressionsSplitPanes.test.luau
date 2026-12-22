local Parent = script:FindFirstAncestor("PageRuntime").Parent
local CreatePulseModule = require(Parent.Pulse.createPulse)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local AttachImpressionsModule = require(Parent.Impressions.attachImpressions)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local CreateTransientRequestsModule = require(Parent.AppShell.createTransientRequests)
local ImpressionFramesModule = require(Parent.Impressions.impressionFrames)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local config = { min = Vector2.zero, max = Vector2.new(1000, 800) }

local function mountPane(p1, EntryKey, ScreenGui, YOffset)
	-- upvalues: List (copy), SignalsModule (copy), CreatePulseModule (copy), AttachImpressionsModule (copy), config (copy), ImpressionFramesModule (copy)
	local List1 = {}
	local config1 = {
		scope = {
			onDispose = function(p2)
				-- upvalues: List (upval)
				table.insert(List, p2)
			end
		},
		whileAttached = function(p2)
			-- upvalues: List1 (copy)
			table.insert(List1, p2)
		end,
		isEntryActive = p1.isEntryActive(EntryKey)
	}
	local Signal, Signal2 = SignalsModule.createSignal(1)
	local PulseModule = CreatePulseModule()
	local Sent = {}
	local AttachImpressionsModuleResult = AttachImpressionsModule(config1, {
		entryKey = EntryKey,
		debugName = `Test.{EntryKey}`,
		contentBounds = SignalsModule.createSignal(config)
	}, {
		container = nil,
		scroller = "none",
		visibilityObserver = "none",
		impressionsTag = SignalsModule.createSignal(`Test_Pane_{EntryKey}`),
		dataVersion = Signal,
		isTracking = SignalsModule.createSignal(true),
		area = SignalsModule.createSignal("screen"),
		requests = PulseModule.pulse,
		send = function(_)
			-- upvalues: Sent (copy)
			return function(Tbl)
				-- upvalues: Sent (upval)
				local Copy = table.clone(Tbl)
				table.sort(Copy)
				table.insert(Sent, Copy)
			end
		end
	})
	
	for _, value in List1 do
		for _, value1 in {
			value({
				onDispose = function(p2)
					-- upvalues: List (upval)
					table.insert(List, p2)
				end
			})
		} do
			table.insert(List, value1)
		end
	end
	local Frames = {}
	local Slots = {}
	
	for i = 1, 3 do
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(100, 100)
		Frame.Position = UDim2.fromOffset(if i == 3 then 5000 else (i - 1) * 120, YOffset)
		Frame.Parent = ScreenGui
		Frames[i] = Frame
		local Slot = ImpressionFramesModule.newSlot()
		ImpressionFramesModule.setInstance(Slot, Frame)
		ImpressionFramesModule.write(Slot, AttachImpressionsModuleResult.stamp(false), i, true)
		Slots[i] = Slot
	end
	return {
		sent = Sent,
		moveFrame = function(p2: number, p3)
			-- upvalues: Frames (copy), YOffset (copy), PulseModule (copy)
			Frames[p2].Position = UDim2.fromOffset(if p3 then (p2 - 1) * 120 else 5000, YOffset)
			PulseModule.emit()
		end,
		refresh = function()
			-- upvalues: Signal2 (copy), Signal (copy), AttachImpressionsModuleResult (copy), PulseModule (copy), Slots (copy), ImpressionFramesModule (upval)
			Signal2(Signal(false) + 1)
			local StampResult = AttachImpressionsModuleResult.stamp(false)
			PulseModule.emit()
			
			for i, slot in Slots do
				ImpressionFramesModule.write(slot, StampResult, i, true)
			end
		end
	}
end

local function _(p2)
	-- upvalues: StepFramesModule (copy)
	StepFramesModule(p2, "the engine's layout steps", {
		step = function()
			game:GetService("RunService").PreRender:Wait()
		end
	})
end

DescribeFunction("impressions over a split shell", function()
	-- upvalues: Callback (copy), CreateTransientRequestsModule (copy), ShellTestStructureModule (copy), AppLayoutsModule (copy), CreateAppShellModule (copy), List (copy), ExpectFunction (copy), mountPane (copy), StepFramesModule (copy), ItFunction (copy)
	local function setup()
		-- upvalues: Callback (upval), CreateTransientRequestsModule (upval), ShellTestStructureModule (upval), AppLayoutsModule (upval), CreateAppShellModule (upval), List (upval), ExpectFunction (upval), mountPane (upval), StepFramesModule (upval)
		local CallbackResult, CallbackResult2 = Callback(nil, { createTransientRequests = CreateTransientRequestsModule })
		local ShellTestStructureModuleResult = ShellTestStructureModule({
			bar = { "Home" },
			roles = { Home = { region = "content" } },
			support = { "GameDetails" },
			pages = {
				AppLayoutsModule.page("Prompt", { presentation = "overlay" })
			},
			transients = { AppLayoutsModule.transient("Alert", { dialog = {} }) }
		})
		local AppShellModule = CreateAppShellModule({
			registry = ShellTestStructureModuleResult.registry,
			navigationStructure = ShellTestStructureModuleResult.structure,
			display = CallbackResult2
		})
		CallbackResult.navigation = AppShellModule.navigation
		table.insert(List, AppShellModule.destroy)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.IgnoreGuiInset = true
		ScreenGui.Parent = game:GetService("CoreGui")
		table.insert(List, function()
			-- upvalues: ScreenGui (copy)
			ScreenGui:Destroy()
		end)
		CallbackResult.navigation.navigate("GameDetails")
		ExpectFunction(AppShellModule.panes(false).mode).toBe("split")
		local Keys = {}
		
		for _, value in AppShellModule.state.routeStack(false) do
			Keys[value.name] = value.key
		end
		return AppShellModule, CallbackResult, mountPane(AppShellModule, Keys.Home, ScreenGui, 100), mountPane(AppShellModule, Keys.GameDetails, ScreenGui, 300), function()
			-- upvalues: StepFramesModule (upval), CallbackResult (copy)
			StepFramesModule(3, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			CallbackResult.advance(1)
			StepFramesModule(3, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			CallbackResult.advance(1)
			StepFramesModule(3, "the engine's layout steps", {
				step = function()
					game:GetService("RunService").PreRender:Wait()
				end
			})
			CallbackResult.advance(1)
		end
	end
	
	ItFunction("both panes scan on first load, and a refresh re-sends only its own pane", function()
		-- upvalues: setup (copy), ExpectFunction (upval)
		local _, _, SetupResult3, SetupResult4, SetupResult5 = setup()
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 } })
		SetupResult3.refresh()
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 }, { 1, 2 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 } })
		SetupResult4.refresh()
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 }, { 1, 2 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 }, { 1, 2 } })
	end)
	ItFunction("a peek holds only the content pane, and closing sends what became visible once", function()
		-- upvalues: setup (copy), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4, SetupResult5 = setup()
		SetupResult5()
		SetupResult2.navigation.navigate("Prompt")
		SetupResult3.moveFrame(3, true)
		SetupResult4.moveFrame(3, true)
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 }, { 3 } })
		SetupResult2.navigation.goBack()
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 }, { 3 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 }, { 3 } })
	end)
	ItFunction("a modal transient holds both panes, and closing sends what became visible once", function()
		-- upvalues: setup (copy), ExpectFunction (upval)
		local _, SetupResult2, SetupResult3, SetupResult4, SetupResult5 = setup()
		SetupResult5()
		local ShowDialogResult: () -> () = SetupResult2.showDialog({ route = "Alert" })
		SetupResult3.moveFrame(3, true)
		SetupResult4.moveFrame(3, true)
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 } })
		ShowDialogResult()
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 }, { 3 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 }, { 3 } })
	end)
	ItFunction("an expanded support pane detaches the main pane", function()
		-- upvalues: setup (copy), ExpectFunction (upval)
		local SetupResult, _, SetupResult3, SetupResult4, SetupResult5 = setup()
		SetupResult5()
		SetupResult.layoutMode.setTemporarySupportPaneMode("expanded")
		SetupResult3.moveFrame(3, true)
		SetupResult4.moveFrame(3, true)
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 } })
		ExpectFunction(SetupResult4.sent).toEqual({ { 1, 2 }, { 3 } })
		SetupResult.layoutMode.setTemporarySupportPaneMode(nil)
		SetupResult5()
		ExpectFunction(SetupResult3.sent).toEqual({ { 1, 2 }, { 3 } })
	end)
end)