local Parent = script:FindFirstAncestor("Adaptivity").Parent
local ActionMapModule = require(script.Parent.actionMap)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local CreateFakeUserInputServiceModule = require(Parent.Dev.AdaptivityDev.createFakeUserInputService)
local CreateInputStoreModule = require(script.Parent.createInputStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local Services = {}

local function _(p1)
	-- upvalues: Services (ref)
	Services = p1
end

BeforeAllFunction(function()
	-- upvalues: Jest (copy), Services (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Services (upval), GetServiceFunction (upval)
		local Service = Services[p1]
		
		return if Service == nil then GetServiceFunction(game, p1) else Service
	end)
end)
AfterEachFunction(function()
	-- upvalues: Services (ref)
	Services = {}
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local _ = function(p1)
	-- upvalues: CreateFakeUserInputServiceModule (copy), Services (ref)
	local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(p1)
	Services = FakeUserInputServiceModule.services
	
	return FakeUserInputServiceModule
end

DescribeFunction("InputStore.getLastInputMode", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("is Cursor for mouse and touch, None before any input", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("None")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Touch)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.MouseMovement)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		InputStoreModule.destroy()
	end)
	ItFunction("turns Focus on a directional key outside a text box and keeps it until cursor input", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.MouseMovement)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Keyboard)
		FakeUserInputServiceModule.key(Enum.KeyCode.E)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		FakeUserInputServiceModule.textBox(true)
		FakeUserInputServiceModule.key(Enum.KeyCode.Down)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		FakeUserInputServiceModule.textBox(false)
		ExpectFunction(InputStoreModule.getFocusTriggerKey(false)).toBe(nil)
		FakeUserInputServiceModule.key(Enum.KeyCode.Down)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Focus")
		ExpectFunction(InputStoreModule.getFocusTriggerKey(false)).toBe(Enum.KeyCode.Down)
		FakeUserInputServiceModule.key(Enum.KeyCode.E)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Focus")
		ExpectFunction(InputStoreModule.getFocusTriggerKey(false)).toBe(Enum.KeyCode.Down)
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.MouseButton1)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		ExpectFunction(InputStoreModule.getFocusTriggerKey(false)).toBe(nil)
		InputStoreModule.destroy()
	end)
	ItFunction("ignores directional keys while CoreGui navigation is disabled (web views)", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.MouseMovement)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Keyboard)
		FakeUserInputServiceModule.coreGuiNavigation(false)
		FakeUserInputServiceModule.key(Enum.KeyCode.Down)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		FakeUserInputServiceModule.coreGuiNavigation(true)
		FakeUserInputServiceModule.key(Enum.KeyCode.Down)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Focus")
		InputStoreModule.destroy()
	end)
	ItFunction("is Focus for gamepad unless the gamepad cursor is on, and Cursor in VR", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.Gamepad1)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Focus")
		FakeUserInputServiceModule.gamepadCursor(true)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		FakeUserInputServiceModule.gamepadCursor(false)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Focus")
		FakeUserInputServiceModule.userInput.VREnabled = true
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Gamepad1)
		ExpectFunction(InputStoreModule.getLastInputMode(false)).toBe("Cursor")
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getLastInputMethod", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("is the device class of the last listed input, None before it, unchanged by unlisted types", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getLastInputMethod(false)).toBe("None")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Gamepad1)
		ExpectFunction(InputStoreModule.getLastInputMethod(false)).toBe("Gamepad")
		ExpectFunction(InputStoreModule.getLastInputGroup(false)).toBe("Gamepad")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.MouseMovement)
		ExpectFunction(InputStoreModule.getLastInputMethod(false)).toBe("Mouse")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.TextInput)
		ExpectFunction(InputStoreModule.getLastInputMethod(false)).toBe("Mouse")
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getTextBoxFocused", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("follows text box focus and release", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getTextBoxFocused(false)).toBe(false)
		FakeUserInputServiceModule.textBox(true)
		ExpectFunction(InputStoreModule.getTextBoxFocused(false)).toBe(true)
		FakeUserInputServiceModule.textBox(false)
		ExpectFunction(InputStoreModule.getTextBoxFocused(false)).toBe(false)
		InputStoreModule.destroy()
	end)
	ItFunction("reports every raw focus event with its box, late or stale included, and the focused box", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		local List = {}
		local TextBox = Instance.new("TextBox")
		local TextBox1 = Instance.new("TextBox")
		local OnTextBoxFocusEventResult: () -> () = InputStoreModule.onTextBoxFocusEvent(function(p1, TextBox1)
			-- upvalues: List (copy), TextBox (copy)
			table.insert(List, `{p1} {if TextBox1 == TextBox then "box" else "other"}`)
		end)
		FakeUserInputServiceModule.captureFocus(TextBox)
		ExpectFunction(InputStoreModule.getFocusedTextBox()).toBe(TextBox)
		FakeUserInputServiceModule.textBox(false, TextBox1)
		FakeUserInputServiceModule.textBox(false, TextBox)
		ExpectFunction(InputStoreModule.getFocusedTextBox()).toBeNil()
		ExpectFunction(List).toEqual({ "focused box", "released other", "released box" })
		OnTextBoxFocusEventResult()
		FakeUserInputServiceModule.textBox(true, TextBox)
		ExpectFunction(#List).toBe(3)
		InputStoreModule.destroy()
	end)
	ItFunction("is true when built while a text box has focus", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		
		function FakeUserInputServiceModule.userInput.GetFocusedTextBox()
			return Instance.new("TextBox")
		end
		
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getTextBoxFocused(false)).toBe(true)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.isActionHeld", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ActionMapModule (copy), ExpectFunction (copy)
	ItFunction("holds an action while any of its keys is down on the keyboard or any gamepad, released once all are up", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ActionMapModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad1, {})
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad2, {})
		local InputStoreModule = CreateInputStoreModule()
		local NavigateBackEntry = ActionMapModule.bindings("NavigateBack", "Gamepad")[1]
		local NavigateBackEntry1 = ActionMapModule.bindings("NavigateBack", "Keyboard")[1]
		local Count = 0
		local NavigateBack: () -> () = InputStoreModule.onActionReleased("NavigateBack", function()
			-- upvalues: Count (ref)
			Count += 1
		end)
		ExpectFunction(InputStoreModule.isActionHeld("NavigateBack")).toBe(false)
		FakeUserInputServiceModule.keyDown(NavigateBackEntry, Enum.UserInputType.Gamepad2)
		ExpectFunction(InputStoreModule.isActionHeld("NavigateBack")).toBe(true)
		FakeUserInputServiceModule.keyDown(NavigateBackEntry1)
		ExpectFunction(InputStoreModule.isActionHeld("NavigateBack")).toBe(true)
		FakeUserInputServiceModule.keyUp(NavigateBackEntry1)
		ExpectFunction(InputStoreModule.isActionHeld("NavigateBack")).toBe(true)
		ExpectFunction(Count).toBe(0)
		FakeUserInputServiceModule.keyUp(NavigateBackEntry, Enum.UserInputType.Gamepad2)
		ExpectFunction(InputStoreModule.isActionHeld("NavigateBack")).toBe(false)
		ExpectFunction(Count).toBe(1)
		FakeUserInputServiceModule.keyDown(NavigateBackEntry1)
		FakeUserInputServiceModule.keyUp(ActionMapModule.bindings("Search", "Keyboard")[1])
		ExpectFunction(Count).toBe(1)
		FakeUserInputServiceModule.keyUp(NavigateBackEntry1)
		ExpectFunction(Count).toBe(2)
		NavigateBack()
		FakeUserInputServiceModule.keyDown(NavigateBackEntry1)
		FakeUserInputServiceModule.keyUp(NavigateBackEntry1)
		ExpectFunction(Count).toBe(2)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getTouchEnabled", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("has the engine value when built and follows changes", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.TouchEnabled = true
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getTouchEnabled(false)).toBe(true)
		FakeUserInputServiceModule.touch(false)
		ExpectFunction(InputStoreModule.getTouchEnabled(false)).toBe(false)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getPreferredInput", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("maps the engine preferred input and follows changes (lua-apps InputMode flag-on path)", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.PreferredInput = Enum.PreferredInput.Touch
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getPreferredInput(false)).toBe("Touch")
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.Gamepad)
		ExpectFunction(InputStoreModule.getPreferredInput(false)).toBe("Directional")
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.MicroGamepad)
		ExpectFunction(InputStoreModule.getPreferredInput(false)).toBe("Directional")
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.KeyboardAndMouse)
		ExpectFunction(InputStoreModule.getPreferredInput(false)).toBe("Pointer")
		InputStoreModule.destroy()
	end)
	ItFunction("is Pointer when the engine has no preferred input", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.PreferredInput = nil
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getPreferredInput(false)).toBe("Pointer")
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getIsTvRemote", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("is true while a gamepad is preferred and a connected one has the TV remote select key", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local ButtonCenter = if game:GetEngineFeature("EnableMicroGamepadKeycodes") then Enum.KeyCode.ButtonCenter else Enum.KeyCode.Return
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getIsTvRemote(false)).toBe(false)
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad1, { Enum.KeyCode.ButtonA })
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.Gamepad)
		ExpectFunction(InputStoreModule.getIsTvRemote(false)).toBe(false)
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad2, { ButtonCenter })
		ExpectFunction(InputStoreModule.getIsTvRemote(false)).toBe(true)
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.KeyboardAndMouse)
		ExpectFunction(InputStoreModule.getIsTvRemote(false)).toBe(false)
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.MicroGamepad)
		ExpectFunction(InputStoreModule.getIsTvRemote(false)).toBe(true)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore gamepad facts", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("lists each connected gamepad's kind, and names the glyph family from the confirm button's glyph", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getConnectedGamepadKinds()).toEqual({})
		ExpectFunction(InputStoreModule.getIsGamepadConnected()).toBe(false)
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad2, { Enum.KeyCode.Return })
		ExpectFunction(InputStoreModule.getConnectedGamepadKinds()).toEqual({ "tv_remote" })
		ExpectFunction(InputStoreModule.getIsGamepadConnected()).toBe(true)
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad1, { Enum.KeyCode.ButtonA })
		ExpectFunction(#InputStoreModule.getConnectedGamepadKinds()).toBe(2)
		ExpectFunction(InputStoreModule.getConnectedGamepadKinds()).toContain("full_gamepad")
		
		function FakeUserInputServiceModule.userInput.GetStringForKeyCode(): string
			return "ButtonCross"
		end
		
		ExpectFunction(InputStoreModule.getGamepadGlyphs()).toBe("PlayStation")
		
		function FakeUserInputServiceModule.userInput.GetStringForKeyCode(): string
			return "ButtonA"
		end
		
		ExpectFunction(InputStoreModule.getGamepadGlyphs()).toBe("Xbox")
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.onIsTvRemoteChecked", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("runs listeners after getIsTvRemote is updated, changed or not", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local ButtonCenter = if game:GetEngineFeature("EnableMicroGamepadKeycodes") then Enum.KeyCode.ButtonCenter else Enum.KeyCode.Return
		local InputStoreModule = CreateInputStoreModule()
		local List = {}
		local OnIsTvRemoteCheckedResult: () -> () = InputStoreModule.onIsTvRemoteChecked(function()
			-- upvalues: List (copy), InputStoreModule (copy)
			table.insert(List, InputStoreModule.getIsTvRemote(false))
		end)
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.Gamepad)
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad1, { ButtonCenter })
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad2, { ButtonCenter })
		ExpectFunction(List).toEqual({ false, true, true })
		OnIsTvRemoteCheckedResult()
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad3, { ButtonCenter })
		ExpectFunction(#List).toBe(3)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getIsMicroGamepadPreferred", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("follows the preferred input being MicroGamepad, with no gamepad connected", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getIsMicroGamepadPreferred(false)).toBe(false)
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.Gamepad)
		ExpectFunction(InputStoreModule.getIsMicroGamepadPreferred(false)).toBe(false)
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.MicroGamepad)
		ExpectFunction(InputStoreModule.getIsMicroGamepadPreferred(false)).toBe(true)
		FakeUserInputServiceModule.preferredInput(Enum.PreferredInput.KeyboardAndMouse)
		ExpectFunction(InputStoreModule.getIsMicroGamepadPreferred(false)).toBe(false)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getLastInput", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("is Pointer for mouse and keyboard while a connected gamepad keeps the preferred input Directional", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		for _, value in {
			Enum.UserInputType.MouseMovement,
			Enum.UserInputType.Keyboard
		} do
			local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(value)
			Services = FakeUserInputServiceModule.services
			FakeUserInputServiceModule.userInput.PreferredInput = Enum.PreferredInput.Gamepad
			local InputStoreModule = CreateInputStoreModule()
			ExpectFunction(InputStoreModule.getPreferredInput(false)).toBe("Directional")
			ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Pointer")
			InputStoreModule.destroy()
		end
	end)
	ItFunction("maps every input type as lua-apps InputMode does (:20-37)", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.PreferredInput = Enum.PreferredInput.Gamepad
		local InputStoreModule = CreateInputStoreModule()
		
		for InputType, Last in {
			[Enum.UserInputType.MouseButton1] = "Pointer",
			[Enum.UserInputType.MouseButton2] = "Pointer",
			[Enum.UserInputType.MouseButton3] = "Pointer",
			[Enum.UserInputType.MouseWheel] = "Pointer",
			[Enum.UserInputType.MouseMovement] = "Pointer",
			[Enum.UserInputType.Keyboard] = "Pointer",
			[Enum.UserInputType.TextInput] = "Pointer",
			[Enum.UserInputType.Gamepad1] = "Directional",
			[Enum.UserInputType.Gamepad2] = "Directional",
			[Enum.UserInputType.Gamepad3] = "Directional",
			[Enum.UserInputType.Gamepad4] = "Directional",
			[Enum.UserInputType.Gamepad5] = "Directional",
			[Enum.UserInputType.Gamepad6] = "Directional",
			[Enum.UserInputType.Gamepad7] = "Directional",
			[Enum.UserInputType.Gamepad8] = "Directional",
			[Enum.UserInputType.Touch] = "Touch",
			[Enum.UserInputType.None] = "Pointer"
		} do
			FakeUserInputServiceModule.lastInputType(if Last == "Directional" then Enum.UserInputType.MouseMovement else Enum.UserInputType.Gamepad1)
			FakeUserInputServiceModule.lastInputType(InputType)
			ExpectFunction({
				inputType = InputType,
				last = InputStoreModule.getLastInput(false)
			}).toEqual({ inputType = InputType, last = Last })
		end
		InputStoreModule.destroy()
	end)
	ItFunction("follows LastInputTypeChanged and ignores input types the map does not name", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.MouseMovement)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.PreferredInput = Enum.PreferredInput.Gamepad
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Pointer")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Gamepad1)
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Directional")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Accelerometer)
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Directional")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Touch)
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Touch")
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.MouseButton1)
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Pointer")
		InputStoreModule.destroy()
	end)
	ItFunction("is seeded from the preferred input when the engine's last input type maps to none", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.Accelerometer)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.PreferredInput = Enum.PreferredInput.Gamepad
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Directional")
		InputStoreModule.destroy()
	end)
	ItFunction("is Pointer before any input (None) even with a gamepad preferred: the last input type is read first", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.PreferredInput = Enum.PreferredInput.Gamepad
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getLastInput(false)).toBe("Pointer")
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getGamepadCursorEnabled", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("has the engine value when built and follows changes", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getGamepadCursorEnabled(false)).toBe(false)
		FakeUserInputServiceModule.gamepadCursor(true)
		ExpectFunction(InputStoreModule.getGamepadCursorEnabled(false)).toBe(true)
		FakeUserInputServiceModule.gamepadCursor(false)
		ExpectFunction(InputStoreModule.getGamepadCursorEnabled(false)).toBe(false)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore.getShowsHoverControls", function()
	-- upvalues: ItFunction (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("is true for a Pointer last input or in VR, and follows both", function()
		-- upvalues: CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval)
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.MouseMovement)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		ExpectFunction(InputStoreModule.getShowsHoverControls(false)).toBe(true)
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Touch)
		ExpectFunction(InputStoreModule.getShowsHoverControls(false)).toBe(false)
		FakeUserInputServiceModule.lastInputType(Enum.UserInputType.Gamepad1)
		ExpectFunction(InputStoreModule.getShowsHoverControls(false)).toBe(false)
		FakeUserInputServiceModule.userInput.VREnabled = true
		FakeUserInputServiceModule.touch(false)
		ExpectFunction(InputStoreModule.getShowsHoverControls(false)).toBe(true)
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("InputStore spatial with FFlagDebugVRModeInStudio", function()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function isInStudioMode()
		return UserSettings():GetService("UserGameSettings"):InStudioMode()
	end
	
	local function spatialWith(FFlagDebugVRModeInStudio, VREnabled)
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugVRModeInStudio = FFlagDebugVRModeInStudio
		Callback({ flags = DefaultHostFlagsModuleResult })
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.Touch)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.VREnabled = VREnabled
		local InputStoreModule = CreateInputStoreModule()
		local UsesSpatialLayout = InputStoreModule.getUsesSpatialLayout(false)
		InputStoreModule.destroy()
		
		return UsesSpatialLayout
	end
	
	ItFunction("is spatial in Studio mode with the flag on and VR off, and follows VREnabled otherwise", function()
		-- upvalues: ExpectFunction (upval), spatialWith (copy), isInStudioMode (copy)
		ExpectFunction((spatialWith(true, false))).toBe(isInStudioMode())
		ExpectFunction((spatialWith(false, false))).toBe(false)
		ExpectFunction((spatialWith(true, true))).toBe(true)
		ExpectFunction((spatialWith(false, true))).toBe(true)
	end)
	ItFunction("keeps the Studio emulation when VREnabled changes to false", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), ExpectFunction (upval), isInStudioMode (copy)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugVRModeInStudio = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.Touch)
		Services = FakeUserInputServiceModule.services
		FakeUserInputServiceModule.userInput.VREnabled = true
		local InputStoreModule = CreateInputStoreModule()
		FakeUserInputServiceModule.userInput.VREnabled = false
		FakeUserInputServiceModule.touch(false)
		ExpectFunction(InputStoreModule.getUsesSpatialLayout(false)).toBe(isInStudioMode())
		InputStoreModule.destroy()
	end)
end)
DescribeFunction("createFakeInputStore", function()
	-- upvalues: ItFunction (copy), CreateFakeInputStoreModule (copy), ExpectFunction (copy)
	ItFunction("has settable preferred input, gamepad cursor and text box focus", function()
		-- upvalues: CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		ExpectFunction(FakeInputStoreModule.getPreferredInput(false)).toBe("Pointer")
		FakeInputStoreModule.setPreferredInput("Directional")
		ExpectFunction(FakeInputStoreModule.getPreferredInput(false)).toBe("Directional")
		ExpectFunction(FakeInputStoreModule.getGamepadCursorEnabled(false)).toBe(false)
		FakeInputStoreModule.setGamepadCursorEnabled(true)
		ExpectFunction(FakeInputStoreModule.getGamepadCursorEnabled(false)).toBe(true)
		ExpectFunction(FakeInputStoreModule.getTextBoxFocused(false)).toBe(false)
		FakeInputStoreModule.setTextBoxFocused(true)
		ExpectFunction(FakeInputStoreModule.getTextBoxFocused(false)).toBe(true)
	end)
	ItFunction("has a settable last input, Pointer by default (a desktop with a mouse)", function()
		-- upvalues: CreateFakeInputStoreModule (upval), ExpectFunction (upval)
		local FakeInputStoreModule = CreateFakeInputStoreModule()
		ExpectFunction(FakeInputStoreModule.getLastInput(false)).toBe("Pointer")
		FakeInputStoreModule.setLastInput("Directional")
		ExpectFunction(FakeInputStoreModule.getLastInput(false)).toBe("Directional")
		ExpectFunction(FakeInputStoreModule.getPreferredInput(false)).toBe("Pointer")
	end)
end)