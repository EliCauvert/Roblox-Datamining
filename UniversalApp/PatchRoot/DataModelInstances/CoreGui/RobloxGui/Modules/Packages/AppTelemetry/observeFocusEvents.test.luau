local Parent = script:FindFirstAncestor("AppTelemetry").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FocusTelemetryModule = require(script.Parent.Generated.FocusTelemetry)
local CreateFakeEngineInterfaceModule = require(Parent.Dev.AppFocusDev.createFakeEngineInterface)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateFocusManagerFunction = require(Parent.AppFocus.createFocusManager).createFocusManager
local DATADIALOG = require(Parent.AppShell.transientRoutes).DATA_DIALOG
local ObserveFocusEventsModule = require(script.Parent.observeFocusEvents)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)

local function _(p1)
	return (assert(p1.data, "telemetry call has data"))
end

local _ = function(p1)
	return (assert(assert(p1.data, "telemetry call has data").customFields, "telemetry data has customFields"))
end

local config = {
	GlobalAutoFocusFailureCounter = {
		throttlingPercentage = 10000,
		description = "Records the number of times we detect global autofocus failing. If focus is re-gained, this re-enables the app to increment the counter again.",
		eventName = FocusTelemetryModule.eventNames.GlobalAutoFocusFailureCounter,
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 26, 6, 17 }
	},
	GlobalAutoFocusRecoveryCounter = {
		throttlingPercentage = 10000,
		description = "Records the number of times we detect global autofocus recovery. If focus is regained then and lost again, this re-enables the app to increment the counter again.",
		eventName = FocusTelemetryModule.eventNames.GlobalAutoFocusRecoveryCounter,
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 26, 6, 17 }
	},
	GlobalAutoFocusFailureEvent = {
		throttlingPercentage = 10000,
		description = "Records data associated with global autofocus failing. If focus is re-gained, this re-enables the app to send another event.",
		eventName = FocusTelemetryModule.eventNames.GlobalAutoFocusFailureEvent,
		backends = { "Points" },
		lastUpdated = { 26, 6, 17 }
	},
	KeyboardFocusModeEnteredCounter = {
		lastUpdated = "2026-06-22",
		description = "Counts # of sessions that use keyboard mode.",
		eventName = FocusTelemetryModule.eventNames.KeyboardFocusModeEnteredCounter,
		backends = { "RobloxTelemetryCounter" }
	},
	KeyboardFocusModeEnteredEvent = {
		throttlingPercentage = 10000,
		lastUpdated = "2026-06-22",
		description = "Tracks % of DAUs that use keyboard mode.",
		eventName = FocusTelemetryModule.eventNames.KeyboardFocusModeEnteredEvent,
		backends = { "EventIngest" }
	},
	FocusNavToggledEvent = {
		throttlingPercentage = 10000,
		links = "proto-schemas: production/eventstream/console/focus_nav_toggled.proto",
		description = "Fired when the user enters or exits focus navigation. Sent to ingest_proto.focus_nav_toggled.",
		eventName = FocusTelemetryModule.eventNames.FocusNavToggledEvent,
		backends = { "EventIngest" },
		lastUpdated = { 26, 10, 4 }
	},
	ShortcutBarToggle = {
		throttlingPercentage = 10000,
		links = "proto-schemas: production/eventstream/console/shortcut_bar_toggle.proto",
		description = "Fired when focus navigation dispatches a shortcut the user pressed to a handler. Sent to ingest_proto.shortcut_bar_toggle.",
		eventName = FocusTelemetryModule.eventNames.ShortcutBarToggle,
		backends = { "EventIngest" },
		lastUpdated = { 26, 10, 4 }
	},
	FocusNavToggledCounter = {
		description = "Counts focus navigation entries and exits by entry and input type.",
		eventName = FocusTelemetryModule.eventNames.FocusNavToggledCounter,
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 26, 10, 4 }
	},
	FocusNavShortcutToggleCounter = {
		description = "Counts shortcuts used in focus navigation by action and input type.",
		eventName = FocusTelemetryModule.eventNames.FocusNavShortcutToggleCounter,
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 26, 10, 4 }
	},
	FocusNavToggledPoints = {
		throttlingPercentage = 10000,
		description = "Focus navigation entries and exits with page and keyboard details, for Grafana breakdowns.",
		eventName = FocusTelemetryModule.eventNames.FocusNavToggledPoints,
		backends = { "Points" },
		lastUpdated = { 26, 10, 4 }
	},
	FocusNavShortcutTogglePoints = {
		throttlingPercentage = 10000,
		description = "Shortcuts used in focus navigation with button and page, for Grafana breakdowns.",
		eventName = FocusTelemetryModule.eventNames.FocusNavShortcutTogglePoints,
		backends = { "Points" },
		lastUpdated = { 26, 10, 4 }
	}
}
local GetServiceFunction = game.GetService
local v1 = require(Parent.Dev.AdaptivityDev.createFakeUserInputService)(Enum.UserInputType.None)
local UserInput = v1.userInput
BeforeAllFunction(function()
	-- upvalues: Jest (copy), UserInput (copy), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: UserInput (upval), GetServiceFunction (upval)
		return if p1 == "UserInputService" then UserInput else GetServiceFunction(game, p1)
	end)
end)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy), UserInput (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
	UserInput.PreferredInput = Enum.PreferredInput.KeyboardAndMouse
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function setup(p1)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), CreateFakeEngineInterfaceModule (copy), CreateFocusManagerFunction (copy), SignalsModule (copy), ObserveFocusEventsModule (copy), List (copy), ExpectFunction (copy), config (copy)
	local CallbackResult = Callback()
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	local FakeEngineInterfaceModule = CreateFakeEngineInterfaceModule()
	local FocusManager = CreateFocusManagerFunction({
		coreGui = FakeEngineInterfaceModule,
		playerGui = CreateFakeEngineInterfaceModule(),
		inputStore = FakeInputStoreModule,
		clock = CallbackResult.clock,
		onExperienceLeave = CallbackResult.lifecycle.onExperienceLeave
	})
	local Screen = Instance.new("ScreenGui")
	Screen.Name = "Screen"
	Screen.Parent = game:GetService("CoreGui")
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	Root.BackgroundTransparency = 1
	Root.Selectable = true
	Root.Size = UDim2.fromOffset(10, 10)
	Root.Parent = Screen
	local RouterView = Instance.new("Frame")
	RouterView.Name = "RouterView"
	RouterView.BackgroundTransparency = 1
	RouterView.Selectable = true
	RouterView.Size = UDim2.fromOffset(10, 10)
	local ObserveFocusEventsModuleResult = ObserveFocusEventsModule({
		manager = FocusManager,
		inputStore = FakeInputStoreModule,
		currentPage = SignalsModule.createSignal("Home"),
		openSurfaces = function()
			-- upvalues: p1 (copy), RouterView (copy)
			local P4 = p1 or {}
			
			return {
				previousRoute = "Games",
				currentRoute = "Home",
				tethered = P4.tethered,
				transient = P4.transient,
				dialog = P4.dialog,
				page = RouterView
			}
		end
	})
	table.insert(List, function()
		-- upvalues: ObserveFocusEventsModuleResult (copy), FocusManager (copy), Screen (copy)
		ObserveFocusEventsModuleResult()
		FocusManager.destroy()
		Screen:Destroy()
	end)
	
	return {
		host = CallbackResult,
		inputStore = FakeInputStoreModule,
		coreGui = FakeEngineInterfaceModule,
		manager = FocusManager,
		root = Root,
		routerView = RouterView,
		named = function(FocusNavToggledEvent)
			-- upvalues: CallbackResult (copy), ExpectFunction (upval), config (upval)
			local List = {}
			
			for _, value in CallbackResult.recorded.telemetry do
				if value.config.eventName == FocusNavToggledEvent then
					ExpectFunction(value.config).toEqual(config[FocusNavToggledEvent])
					table.insert(List, value)
				end
			end
			return List
		end
	}
end

DescribeFunction("failsafe events", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), FocusTelemetryModule (copy), ExpectFunction (copy), config (copy)
	ItFunction("sends the failure counter and event, then the recovery counter", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FocusTelemetryModule (upval), ExpectFunction (upval), config (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMode("Focus")
		local RouterView = SetupResult.routerView
		SetupResult.manager.openScope({
			autoFocus = true,
			root = SetupResult.root,
			targets = function()
				-- upvalues: RouterView (copy)
				return { RouterView }
			end
		})
		SetupResult.host.advance(5.1)
		DeliverSignalsModule()
		local NamedResult = SetupResult.named(FocusTelemetryModule.eventNames.GlobalAutoFocusFailureCounter)
		ExpectFunction(#NamedResult).toBe(1)
		ExpectFunction(NamedResult[1].method).toBe("LogCounter")
		ExpectFunction(NamedResult[1].data).toEqual({
			customFields = { FailureReason = "FocusingTargetFailed" }
		})
		ExpectFunction(NamedResult[1].value).toBeNil()
		local NamedResult1 = SetupResult.named(FocusTelemetryModule.eventNames.GlobalAutoFocusFailureEvent)
		ExpectFunction(#NamedResult1).toBe(1)
		ExpectFunction(NamedResult1[1].method).toBe("LogEvent")
		ExpectFunction(assert(NamedResult1[1].data, "telemetry call has data").standardizedFields).toEqual({
			Enum.TelemetryStandardizedField.AddSessionInfo,
			Enum.TelemetryStandardizedField.AddOsInfo
		})
		ExpectFunction((assert(assert(NamedResult1[1].data, "telemetry call has data").customFields, "telemetry data has customFields"))).toEqual({
			SelectedCoreObject = "nil",
			SelectedObject = "nil",
			FocusedGuiObject = "nil",
			PrevRoute = "Games",
			CurrentRoute = "Home",
			FocusTarget1 = "RouterView",
			PrevFocusTarget1 = "RouterView",
			FocusPriority = "RouterView",
			FocusSurface_RouterView = "RouterView"
		})
		RouterView.Parent = SetupResult.root
		DeliverSignalsModule()
		SetupResult.host.advance(0.1)
		DeliverSignalsModule()
		local NamedResult2 = SetupResult.named(FocusTelemetryModule.eventNames.GlobalAutoFocusRecoveryCounter)
		ExpectFunction(#NamedResult2).toBe(1)
		ExpectFunction(NamedResult2[1]).toEqual({
			method = "LogCounter",
			config = config.GlobalAutoFocusRecoveryCounter
		})
	end)
end)
DescribeFunction("failure event surfaces", function()
	-- upvalues: setup (copy), DeliverSignalsModule (copy), FocusTelemetryModule (copy), ItFunction (copy), DATADIALOG (copy), ExpectFunction (copy)
	local function failureFields(Route)
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FocusTelemetryModule (upval)
		local DialogFrame = Instance.new("Frame")
		DialogFrame.Name = "DialogFrame"
		local Tethered = Instance.new("Frame")
		Tethered.Name = "Tethered"
		local Transient = Instance.new("Frame")
		Transient.Name = "Transient"
		local SetupResult = setup({
			tethered = Tethered,
			transient = Transient,
			dialog = { frame = DialogFrame, route = Route }
		})
		SetupResult.inputStore.setLastInputMode("Focus")
		local RouterView = SetupResult.routerView
		SetupResult.manager.openScope({
			autoFocus = true,
			root = SetupResult.root,
			targets = function()
				-- upvalues: RouterView (copy)
				return { RouterView }
			end
		})
		SetupResult.host.advance(5.1)
		DeliverSignalsModule()
		
		return (assert(assert(SetupResult.named(FocusTelemetryModule.eventNames.GlobalAutoFocusFailureEvent)[1].data, "telemetry call has data").customFields, "telemetry data has customFields"))
	end
	
	ItFunction("names the dialog, tethered and transient surfaces, the highest as the priority, and OverlayType", function()
		-- upvalues: failureFields (copy), DATADIALOG (upval), ExpectFunction (upval)
		local FailureFieldsResult = failureFields(DATADIALOG)
		ExpectFunction(FailureFieldsResult.OverlayType).toBe("modal")
		ExpectFunction(FailureFieldsResult.FocusPriority).toBe("CentralOverlay")
		ExpectFunction(FailureFieldsResult.FocusSurface_CentralOverlay).toBe("DialogFrame")
		ExpectFunction(FailureFieldsResult.FocusSurface_ContextualMenu).toBe("Tethered")
		ExpectFunction(FailureFieldsResult.FocusSurface_PopUp).toBe("Transient")
		ExpectFunction(FailureFieldsResult.FocusSurface_RouterView).toBe("RouterView")
		ExpectFunction(FailureFieldsResult.FocusSurface_GlobalNavBar).toBeNil()
		ExpectFunction(failureFields("Settings").OverlayType).toBe("Settings")
	end)
end)
DescribeFunction("focus navigation toggles", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), FocusTelemetryModule (copy), ExpectFunction (copy), UserInput (copy)
	ItFunction("logs enter and exit with input type and page, and the keyboard duration", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FocusTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMethod("Keyboard")
		DeliverSignalsModule()
		SetupResult.inputStore.setLastInputMode("Focus")
		local NamedResult = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)
		ExpectFunction(#NamedResult).toBe(1)
		ExpectFunction(NamedResult[1].method).toBe("LogEvent")
		ExpectFunction(NamedResult[1].data).toEqual({
			customFields = { entry = "enter", input_type = "Keyboard", page = "Home" }
		})
		local NamedResultEntry = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledPoints)[1]
		ExpectFunction(NamedResultEntry.method).toBe("LogEvent")
		ExpectFunction(NamedResultEntry.data).toEqual(NamedResult[1].data)
		local NamedResultEntry1 = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledCounter)[1]
		ExpectFunction(NamedResultEntry1.method).toBe("LogCounter")
		ExpectFunction(NamedResultEntry1.data).toEqual({
			customFields = { entry = "enter", input_type = "Keyboard" }
		})
		ExpectFunction(NamedResultEntry1.value).toBe(1)
		local StandardizedFields = {
			Enum.TelemetryStandardizedField.AddOsInfo,
			Enum.TelemetryStandardizedField.AddSessionInfo
		}
		local NamedResult1 = SetupResult.named(FocusTelemetryModule.eventNames.KeyboardFocusModeEnteredEvent)
		ExpectFunction(#NamedResult1).toBe(1)
		ExpectFunction(NamedResult1[1].method).toBe("LogEvent")
		ExpectFunction(NamedResult1[1].data).toEqual({
			customFields = {},
			standardizedFields = StandardizedFields
		})
		local NamedResult2 = SetupResult.named(FocusTelemetryModule.eventNames.KeyboardFocusModeEnteredCounter)
		ExpectFunction(#NamedResult2).toBe(1)
		ExpectFunction(NamedResult2[1].method).toBe("LogCounter")
		ExpectFunction(NamedResult2[1].data).toEqual({
			customFields = {},
			standardizedFields = StandardizedFields
		})
		ExpectFunction(NamedResult2[1].value).toBeNil()
		SetupResult.host.advance(2)
		SetupResult.inputStore.setLastInputMode("Cursor")
		local NamedResult3 = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)
		ExpectFunction(#NamedResult3).toBe(2)
		ExpectFunction((assert(assert(NamedResult3[2].data, "telemetry call has data").customFields, "telemetry data has customFields"))).toEqual({
			entry = "exit",
			input_type = "Keyboard",
			page = "Home",
			keyboard_navigation_duration = 2000
		})
		SetupResult.inputStore.setLastInputMode("Focus")
		ExpectFunction(#SetupResult.named(FocusTelemetryModule.eventNames.KeyboardFocusModeEnteredEvent)).toBe(1)
	end)
	ItFunction("labels the toggle with the last mapped input method and ignores unmapped input types", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval), FocusTelemetryModule (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMethod("Touch")
		DeliverSignalsModule()
		SetupResult.inputStore.setLastInputMode("Focus")
		ExpectFunction(assert(assert(SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)[1].data, "telemetry call has data").customFields, "telemetry data has customFields").input_type).toBe("Touch")
		SetupResult.inputStore.setLastInputMode("Cursor")
		ExpectFunction(assert(assert(SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)[2].data, "telemetry call has data").customFields, "telemetry data has customFields").input_type).toBe("Touch")
		SetupResult.inputStore.setLastInputMethod("Mouse")
		DeliverSignalsModule()
		SetupResult.inputStore.setLastInputMode("Focus")
		ExpectFunction(assert(assert(SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)[3].data, "telemetry call has data").customFields, "telemetry data has customFields").input_type).toBe("Mouse")
	end)
	ItFunction("labels a gamepad-preferred session Gamepad and counts a selection without the cursor as active", function()
		-- upvalues: setup (upval), UserInput (upval), DeliverSignalsModule (upval), FocusTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		UserInput.PreferredInput = Enum.PreferredInput.Gamepad
		SetupResult.inputStore.setLastInputMode("Cursor")
		SetupResult.manager.openScope({ root = SetupResult.root }).focus(SetupResult.root)
		DeliverSignalsModule()
		local NamedResult = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)
		ExpectFunction(#NamedResult).toBe(1)
		ExpectFunction(NamedResult[1].data).toEqual({
			customFields = { entry = "enter", input_type = "Gamepad", page = "Home" }
		})
	end)
end)
DescribeFunction("shortcuts", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), FocusTelemetryModule (copy), ExpectFunction (copy)
	ItFunction("logs a dispatched shortcut at press while focus navigation is active", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FocusTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMode("Focus")
		SetupResult.manager.openScope({
			root = SetupResult.root,
			onBack = function()
				return function(): boolean
					return true
				end
			end
		}).focus(SetupResult.root)
		DeliverSignalsModule()
		SetupResult.coreGui.press(Enum.KeyCode.ButtonB)
		local NamedResult = SetupResult.named(FocusTelemetryModule.eventNames.ShortcutBarToggle)
		ExpectFunction(#NamedResult).toBe(1)
		ExpectFunction(NamedResult[1].method).toBe("LogEvent")
		ExpectFunction((assert(assert(NamedResult[1].data, "telemetry call has data").customFields, "telemetry data has customFields"))).toEqual({
			btn = "ButtonB",
			action = "NavigateBack",
			page = "Home",
			input_type = "Gamepad"
		})
		local NamedResult1 = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavShortcutTogglePoints)
		ExpectFunction(#NamedResult1).toBe(1)
		ExpectFunction(NamedResult1[1].method).toBe("LogEvent")
		ExpectFunction(NamedResult1[1].data).toEqual(NamedResult[1].data)
		local NamedResultEntry = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavShortcutToggleCounter)[1]
		ExpectFunction(NamedResultEntry.method).toBe("LogCounter")
		ExpectFunction(NamedResultEntry.data).toEqual({
			customFields = { action = "NavigateBack", input_type = "Gamepad" }
		})
		ExpectFunction(NamedResultEntry.value).toBe(1)
	end)
end)
DescribeFunction("trigger key, hold completions and the FocusNavigation session", function()
	-- upvalues: ItFunction (copy), setup (copy), DeliverSignalsModule (copy), FocusTelemetryModule (copy), ExpectFunction (copy), List (copy), v1 (copy)
	ItFunction("sends the trigger key on a Keyboard enter and on its exit", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), FocusTelemetryModule (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMethod("Keyboard")
		DeliverSignalsModule()
		SetupResult.inputStore.setFocusTriggerKey(Enum.KeyCode.Down)
		SetupResult.inputStore.setLastInputMode("Focus")
		local NamedResult = SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)
		ExpectFunction(assert(assert(NamedResult[1].data, "telemetry call has data").customFields, "telemetry data has customFields").keyboard_navigation_trigger).toBe("Down")
		ExpectFunction(SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledPoints)[1].data).toEqual(NamedResult[1].data)
		SetupResult.inputStore.setLastInputMode("Cursor")
		ExpectFunction(assert(assert(SetupResult.named(FocusTelemetryModule.eventNames.FocusNavToggledEvent)[2].data, "telemetry call has data").customFields, "telemetry data has customFields").keyboard_navigation_trigger).toBe("Down")
	end)
	ItFunction("logs a completed hold on a target as a shortcut toggle, and nothing under the gamepad cursor", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), List (upval), ExpectFunction (upval), FocusTelemetryModule (upval)
		local SetupResult = setup()
		SetupResult.inputStore.setLastInputMode("Focus")
		SetupResult.manager.openScope({ root = SetupResult.root }).focus(SetupResult.root)
		DeliverSignalsModule()
		table.insert(List, (SetupResult.manager.holdOnTarget({
			action = "HoldToPlay",
			target = SetupResult.root,
			enabled = function(): boolean
				return true
			end,
			onHoldChanged = function() end,
			onComplete = function() end
		})))
		local HoldResult: () -> () = SetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		ExpectFunction(#SetupResult.named(FocusTelemetryModule.eventNames.ShortcutBarToggle)).toBe(0)
		SetupResult.host.advance(0.75)
		HoldResult()
		local NamedResult = SetupResult.named(FocusTelemetryModule.eventNames.ShortcutBarToggle)
		ExpectFunction(#NamedResult).toBe(1)
		ExpectFunction((assert(assert(NamedResult[1].data, "telemetry call has data").customFields, "telemetry data has customFields"))).toEqual({
			btn = "ButtonA",
			action = "HoldToPlay",
			page = "Home",
			input_type = "Gamepad"
		})
		SetupResult.inputStore.setLastInputMode("Cursor")
		SetupResult.inputStore.setGamepadCursorEnabled(true)
		SetupResult.coreGui.hold(Enum.KeyCode.ButtonA)
		SetupResult.host.advance(0.75)
		ExpectFunction(#SetupResult.named(FocusTelemetryModule.eventNames.ShortcutBarToggle)).toBe(1)
	end)
	ItFunction("sets the session on the first selection and removes it when a pointer input dismisses focus", function()
		-- upvalues: setup (upval), DeliverSignalsModule (upval), ExpectFunction (upval), v1 (upval)
		local SetupResult = setup()
		
		local function sessionCalls()
			-- upvalues: SetupResult (copy)
			local List = {}
			
			for _, call in SetupResult.host.calls do
				if call.hostInterface == "session" then
					table.insert(List, { call.method, table.unpack(call.arguments) })
				end
			end
			return List
		end
		
		SetupResult.inputStore.setLastInputMethod("Gamepad")
		local OpenScopeResult = SetupResult.manager.openScope({ root = SetupResult.root })
		OpenScopeResult.focus(SetupResult.root)
		DeliverSignalsModule()
		ExpectFunction((sessionCalls())).toEqual({ { "setSession", "level1", "focusNavigation", "Gamepad" } })
		SetupResult.inputStore.setLastInputMethod("Mouse")
		v1.lastInputType(Enum.UserInputType.MouseButton1)
		DeliverSignalsModule()
		ExpectFunction(sessionCalls()[2]).toEqual({ "removeSession", "focusNavigation" })
		OpenScopeResult.focus(SetupResult.root)
		DeliverSignalsModule()
		ExpectFunction(sessionCalls()[3]).toEqual({ "setSession", "level1", "focusNavigation", "Mouse" })
	end)
end)
DescribeFunction("throttle flags", function()
	-- upvalues: FocusTelemetryModule (copy), DefaultHostFlagsModule (copy), Jest (copy), Parent (copy), Callback (copy), ItFunction (copy), ExpectFunction (copy)
	local List = {}
	
	for _, eventName in FocusTelemetryModule.eventNames do
		local ThrottleHundredthsPercentName: string = `{eventName}ThrottleHundredthsPercent`
		
		if DefaultHostFlagsModule()[`FInt{ThrottleHundredthsPercentName}`] ~= nil then
			table.insert(List, { flag = ThrottleHundredthsPercentName, event = eventName })
		end
	end
	table.sort(List, function(A, B): boolean
		return A.event < B.event
	end)
	
	local function throttleOf(p2, p3, Event)
		-- upvalues: DefaultHostFlagsModule (upval), Jest (upval), Parent (upval), Callback (upval)
		local Copy = table.clone((DefaultHostFlagsModule()))
		
		if p3 ~= nil then
			Copy[`FInt{p2}`] = p3
		end
		local FocusAnalyticsModule = nil
		local v2 = nil
		Jest.isolateModules(function()
			-- upvalues: Parent (upval), v2 (ref), Callback (upval), Copy (copy), FocusAnalyticsModule (ref)
			v2 = Callback({ flags = Copy }, (require(Parent.Host.RuntimeHost)))
			FocusAnalyticsModule = require(script.Parent.FocusAnalytics)
		end)
		FocusAnalyticsModule.logFocusNavToggled({ entry = "enter" })
		FocusAnalyticsModule.logFocusNavShortcutToggle({ btn = "A", action = "x" })
		
		for _, value in v2.recorded.telemetry do
			if value.config.eventName == Event then
				return value.config.throttlingPercentage
			end
		end
		return "not logged"
	end
	
	ItFunction("defaults each throttle to 10000", function()
		-- upvalues: List (copy), ExpectFunction (upval), throttleOf (copy)
		for _, value in List do
			ExpectFunction((throttleOf(value.flag, nil, value.event))).toBe(10000)
		end
	end)
	ItFunction("reads each throttle from its flag", function()
		-- upvalues: List (copy), ExpectFunction (upval), throttleOf (copy)
		for _, value in List do
			ExpectFunction((throttleOf(value.flag, 2500, value.event))).toBe(2500)
		end
	end)
end)