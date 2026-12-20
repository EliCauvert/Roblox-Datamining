local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local WithServiceFallbackModule = require(Parent.Dev.HostDev.withServiceFallback)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local ShellEventsTelemetryModule = require(script.Parent.Generated.ShellEventsTelemetry)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
Jest.mock(Parent.AppTelemetry.ShellEventsAnalytics, function()
	-- upvalues: Jest (copy), Parent (copy), List (copy)
	local Copy = table.clone((Jest.requireActual(Parent.AppTelemetry.ShellEventsAnalytics)))
	
	for _, value in {
		"sendUiShellStatusBarTapped",
		"sendInputTypeChanged",
		"sendUiShellOrientationChanged"
	} do
		Copy[value] = function(p1, p2)
			-- upvalues: List (upval), value (copy)
			table.insert(List, { value, p1, p2 })
		end
	end
	return Copy
end)
local ObserveShellEventsModule = require(script.Parent.observeShellEvents)
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)
local GetServiceFunction = game.GetService
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent1 = Instance.new("BindableEvent")
local WithServiceFallbackModuleResult = WithServiceFallbackModule({
	StatusBarTapped = BindableEvent.Event,
	GamepadConnected = BindableEvent1.Event,
	GamepadDisconnected = Instance.new("BindableEvent").Event,
	PreferredInput = Enum.PreferredInput.Gamepad
}, GetServiceFunction(game, "UserInputService"))
BeforeEachFunction(function()
	-- upvalues: List (copy), Jest (copy), WithServiceFallbackModuleResult (copy), GetServiceFunction (copy)
	table.clear(List)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: WithServiceFallbackModuleResult (upval), GetServiceFunction (upval)
		return if p1 == "UserInputService" then WithServiceFallbackModuleResult else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function sent(p1)
	-- upvalues: List (copy)
	local List1 = {}
	
	for _, value in List do
		if value[1] == p1 then
			table.insert(List1, { value[2], value[3] })
		end
	end
	return List1
end

local function start(Enabled)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), SignalsModule (copy), CreateFakeInputStoreModule (copy), ObserveShellEventsModule (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagLogInputTypeChangedTvRemote1 = Enabled == true
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(390.6, 844.2) }, { flags = DefaultHostFlagsModuleResult })
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputGroup("Touch")
	
	return CallbackResult, CallbackResult2, Signal2, ObserveShellEventsModule({
		currentPage = Signal,
		display = CallbackResult2,
		inputStore = FakeInputStoreModule
	}), FakeInputStoreModule
end

DescribeFunction("observeShellEvents", function()
	-- upvalues: ItFunction (copy), start (copy), BindableEvent (copy), DeliverSignalsModule (copy), ExpectFunction (copy), sent (copy), BindableEvent1 (copy), ShellEventsTelemetryModule (copy), DefaultHostFlagsModule (copy), Callback (copy), CreateFakeInputStoreModule (copy), ObserveShellEventsModule (copy), SignalsModule (copy)
	ItFunction("sends uiShellStatusBarTapped with the page on a tap", function()
		-- upvalues: start (upval), BindableEvent (upval), DeliverSignalsModule (upval), ExpectFunction (upval), sent (upval)
		local _, _, StartResult3, StartResult4 = start()
		BindableEvent:Fire()
		DeliverSignalsModule()
		StartResult3("Home")
		BindableEvent:Fire()
		DeliverSignalsModule()
		StartResult4()
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction((sent("sendUiShellStatusBarTapped"))).toEqual({
			{ "StatusBar", { page = "Unknown" } },
			{ "StatusBar", { page = "Home" } }
		})
	end)
	ItFunction("sends inputTypeChanged at start and when the input group or the gamepads change", function()
		-- upvalues: start (upval), DeliverSignalsModule (upval), BindableEvent1 (upval), ExpectFunction (upval), sent (upval), ShellEventsTelemetryModule (upval)
		local _, _, _, StartResult4, StartResult5 = start(true)
		StartResult5.setLastInputGroup("MouseAndKeyboard")
		DeliverSignalsModule()
		StartResult5.setLastInputGroup("MouseAndKeyboard")
		DeliverSignalsModule()
		StartResult5.setConnectedGamepadKinds({ "full_gamepad", "tv_remote" })
		BindableEvent1:Fire(Enum.UserInputType.Gamepad2)
		DeliverSignalsModule()
		ExpectFunction(#sent("sendInputTypeChanged")).toBe(2)
		StartResult5.recheckIsTvRemote(true)
		DeliverSignalsModule()
		StartResult4()
		local SendInputTypeChanged = sent("sendInputTypeChanged")
		ExpectFunction(#SendInputTypeChanged).toBe(3)
		ExpectFunction(SendInputTypeChanged[1]).toEqual({
			ShellEventsTelemetryModule.eventNames.inputTypeChanged,
			{
				inputType = "Touch",
				gamepadConnected = false,
				anyFullGamepadConnected = false,
				connectedGamepads = "",
				isTvRemote = false
			}
		})
		ExpectFunction(SendInputTypeChanged[2][2].inputType).toBe("MouseAndKeyboard")
		ExpectFunction(SendInputTypeChanged[3][2]).toEqual({
			inputType = "MouseAndKeyboard",
			gamepadConnected = true,
			anyFullGamepadConnected = true,
			connectedGamepads = "full_gamepad,tv_remote",
			isTvRemote = true
		})
	end)
	ItFunction("logs gamepadConnected when any gamepad is connected, not only the first", function()
		-- upvalues: start (upval), BindableEvent1 (upval), DeliverSignalsModule (upval), ExpectFunction (upval), sent (upval)
		local _, _, _, StartResult4, StartResult5 = start(true)
		StartResult5.setConnectedGamepadKinds({ "tv_remote" })
		BindableEvent1:Fire(Enum.UserInputType.Gamepad2)
		StartResult5.recheckIsTvRemote(true)
		DeliverSignalsModule()
		StartResult4()
		ExpectFunction(sent("sendInputTypeChanged")[2][2].gamepadConnected).toBe(true)
	end)
	ItFunction("sends only inputType and gamepadConnected with FFlagLogInputTypeChangedTvRemote1 off", function()
		-- upvalues: start (upval), ExpectFunction (upval), sent (upval), ShellEventsTelemetryModule (upval)
		local _, _, _, StartResult4 = start(false)
		StartResult4()
		ExpectFunction((sent("sendInputTypeChanged"))).toEqual({
			{
				ShellEventsTelemetryModule.eventNames.inputTypeChanged,
				{ inputType = "Touch", gamepadConnected = false }
			}
		})
	end)
	ItFunction("classifies no gamepad with FFlagLogInputTypeChangedTvRemote1 off, and reports whether one is connected", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateFakeInputStoreModule (upval), ObserveShellEventsModule (upval), SignalsModule (upval), ExpectFunction (upval), sent (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagLogInputTypeChangedTvRemote1 = false
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(390.6, 844.2) }, { flags = DefaultHostFlagsModuleResult })
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		FakeInputStoreModule.setLastInputGroup("Touch")
		FakeInputStoreModule.setConnectedGamepadKinds({ "full_gamepad" })
		local Count = 0
		local GetConnectedGamepadKindsFunction = FakeInputStoreModule.getConnectedGamepadKinds
		
		function FakeInputStoreModule.getConnectedGamepadKinds()
			-- upvalues: Count (ref), GetConnectedGamepadKindsFunction (copy)
			Count += 1
			
			return GetConnectedGamepadKindsFunction()
		end
		
		ObserveShellEventsModule({
			currentPage = SignalsModule.createSignal(nil),
			display = CallbackResult2,
			inputStore = FakeInputStoreModule
		})()
		ExpectFunction(Count).toBe(0)
		ExpectFunction(sent("sendInputTypeChanged")[1][2].gamepadConnected).toBe(true)
	end)
	ItFunction("sends uiShellOrientationChanged at start and on an orientation change, with the level2 sessions", function()
		-- upvalues: start (upval), sent (upval), ExpectFunction (upval)
		local StartResult, StartResult2, StartResult3, StartResult4 = start()
		StartResult.set.session("level2a", { id = "a-id", tag = "a-tag" })
		StartResult3("Games")
		StartResult2.setViewportSize(Vector2.new(844, 390))
		StartResult2.setViewportSize(Vector2.new(900, 400))
		StartResult4()
		local SendUiShellOrientationChanged = sent("sendUiShellOrientationChanged")
		ExpectFunction(#SendUiShellOrientationChanged).toBe(2)
		ExpectFunction(SendUiShellOrientationChanged[1]).toEqual({
			"app",
			{
				deviceOrientation = "Portrait",
				viewportX = 390,
				viewportY = 844,
				universeId = "0"
			}
		})
		ExpectFunction(SendUiShellOrientationChanged[2]).toEqual({
			"app",
			{
				deviceOrientation = "Landscape",
				page = "Games",
				viewportX = 844,
				viewportY = 390,
				universeId = "0",
				l2a_session_id = "a-id",
				l2a_session_tag = "a-tag"
			}
		})
	end)
end)