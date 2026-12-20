local Parent = script:FindFirstAncestor("Adaptivity").Parent
local SignalsModule = require(Parent.Signals)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local ActionMapModule = require(script.Parent.actionMap)
local InputTypesModule = require(script.Parent.inputTypes)
local CreateLastInputModeModule = require(script.Parent.createLastInputMode)
local CreateTextBoxFocusedModule = require(script.Parent.createTextBoxFocused)
local CreateTouchEnabledModule = require(script.Parent.createTouchEnabled)

local function _(PreferredInput): string
	return if PreferredInput == Enum.PreferredInput.Gamepad or PreferredInput == Enum.PreferredInput.MicroGamepad then "Directional" elseif PreferredInput == Enum.PreferredInput.Touch then "Touch" else "Pointer"
end

local function createPreferredInput()
	-- upvalues: SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local PreferredInput = UserInputService.PreferredInput
	local Signal, Signal2 = SignalsModule.createSignal(if PreferredInput == Enum.PreferredInput.Gamepad or PreferredInput == Enum.PreferredInput.MicroGamepad then "Directional" elseif PreferredInput == Enum.PreferredInput.Touch then "Touch" else "Pointer")
	local Connection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		-- upvalues: Signal2 (copy), UserInputService (copy)
		local PreferredInput = UserInputService.PreferredInput
		Signal2(if PreferredInput == Enum.PreferredInput.Gamepad or PreferredInput == Enum.PreferredInput.MicroGamepad then "Directional" elseif PreferredInput == Enum.PreferredInput.Touch then "Touch" else "Pointer")
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end

local function createLastInput(Callback)
	-- upvalues: InputTypesModule (copy), SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local Signal, Signal2 = SignalsModule.createSignal(InputTypesModule.lastInputOf(UserInputService:GetLastInputType()) or Callback(false))
	local LastInputTypeChangedConnection = UserInputService.LastInputTypeChanged:Connect(function()
		-- upvalues: InputTypesModule (upval), UserInputService (copy), Signal2 (copy)
		local LastInputOfResult = InputTypesModule.lastInputOf(UserInputService:GetLastInputType())
		
		if LastInputOfResult ~= nil then
			Signal2(LastInputOfResult)
		end
	end)
	
	return Signal, function()
		-- upvalues: LastInputTypeChangedConnection (copy)
		LastInputTypeChangedConnection:Disconnect()
	end
end

local function createGamepadCursorEnabled()
	-- upvalues: SignalsModule (copy)
	local GamepadService = game:GetService("GamepadService")
	local Signal, Signal2 = SignalsModule.createSignal(GamepadService.GamepadCursorEnabled)
	local Connection = GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function()
		-- upvalues: Signal2 (copy), GamepadService (copy)
		Signal2(GamepadService.GamepadCursorEnabled)
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end

local function createSpatial()
	-- upvalues: HostFlagsModule (copy), SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	
	local function _()
		-- upvalues: HostFlagsModule (upval), UserInputService (copy)
		return (if HostFlagsModule().FFlagDebugVRModeInStudio then UserSettings():GetService("UserGameSettings"):InStudioMode() else false) or UserInputService.VREnabled == true
	end
	
	local Signal, Signal2 = SignalsModule.createSignal((if HostFlagsModule().FFlagDebugVRModeInStudio then UserSettings():GetService("UserGameSettings"):InStudioMode() else false) or UserInputService.VREnabled == true)
	local Connection = UserInputService:GetPropertyChangedSignal("VREnabled"):Connect(function()
		-- upvalues: Signal2 (copy), HostFlagsModule (upval), UserInputService (copy)
		Signal2((if HostFlagsModule().FFlagDebugVRModeInStudio then UserSettings():GetService("UserGameSettings"):InStudioMode() else false) or UserInputService.VREnabled == true)
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end

local function createIsTvRemote()
	-- upvalues: ActionMapModule (copy), SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local TvRemoteSelectKeyResult = ActionMapModule.tvRemoteSelectKey(game:GetEngineFeature("EnableMicroGamepadKeycodes"))
	
	local function isTvRemote(): boolean
		-- upvalues: UserInputService (copy), TvRemoteSelectKeyResult (copy)
		local PreferredInput = UserInputService.PreferredInput
		
		if PreferredInput ~= Enum.PreferredInput.Gamepad and PreferredInput ~= Enum.PreferredInput.MicroGamepad then
			return false
		end
		for _, connectedGamepad in UserInputService:GetConnectedGamepads() do
			if UserInputService:GamepadSupports(connectedGamepad, TvRemoteSelectKeyResult) then
				return true
			end
		end
		return false
	end
	
	local Signal, Signal2 = SignalsModule.createSignal((isTvRemote()))
	local Tbl = {}
	
	local function refresh()
		-- upvalues: Signal2 (copy), isTvRemote (copy), Tbl (copy)
		Signal2((isTvRemote()))
		
		for i in table.clone(Tbl) do
			if Tbl[i] then
				i()
			end
		end
	end
	
	local Connection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refresh)
	local GamepadConnectedConnection = UserInputService.GamepadConnected:Connect(refresh)
	
	return Signal, function(Key)
		-- upvalues: Tbl (copy)
		Tbl[Key] = true
		
		return function()
			-- upvalues: Tbl (upval), Key (copy)
			Tbl[Key] = nil
		end
	end, function()
		-- upvalues: Tbl (copy), Connection (copy), GamepadConnectedConnection (copy)
		table.clear(Tbl)
		Connection:Disconnect()
		GamepadConnectedConnection:Disconnect()
	end
end

local function createIsMicroGamepadPreferred()
	-- upvalues: SignalsModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local Signal, Signal2 = SignalsModule.createSignal(UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad)
	local Connection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		-- upvalues: Signal2 (copy), UserInputService (copy)
		Signal2(UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad)
	end)
	
	return Signal, function()
		-- upvalues: Connection (copy)
		Connection:Disconnect()
	end
end

local _ = function(GetLastInput, GetUsesSpatialLayout)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(p1)
		-- upvalues: GetLastInput (copy), GetUsesSpatialLayout (copy)
		return GetLastInput(p1) == "Pointer" or GetUsesSpatialLayout(p1)
	end)
end

local function createActionInput()
	-- upvalues: ActionMapModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local Tbl = {}
	local InputEndedConnection = nil
	
	local function isHeld(Action, KeyCode, UserInputType): boolean
		-- upvalues: ActionMapModule (upval), UserInputService (copy)
		for _, value in ActionMapModule.bindings(Action, "Keyboard") do
			if (value ~= KeyCode or UserInputType ~= Enum.UserInputType.Keyboard) and UserInputService:IsKeyDown(value) then
				return true
			end
		end
		local Gamepad = ActionMapModule.bindings(Action, "Gamepad")
		
		if #Gamepad == 0 then
			return false
		end
		for _, connectedGamepad in UserInputService:GetConnectedGamepads() do
			for _, value1 in Gamepad do
				if (value1 ~= KeyCode or connectedGamepad ~= UserInputType) and UserInputService:IsGamepadButtonDown(connectedGamepad, value1) then
					return true
				end
			end
		end
		return false
	end
	
	local function onEnded(Input)
		-- upvalues: Tbl (copy), ActionMapModule (upval), isHeld (copy)
		for i in table.clone(Tbl) do
			if Tbl[i] and table.find(ActionMapModule.bindings(i.action), Input.KeyCode) ~= nil and not isHeld(i.action, Input.KeyCode, Input.UserInputType) then
				i.listener()
			end
		end
	end
	
	return function(p1)
		-- upvalues: isHeld (copy)
		return (isHeld(p1, nil, nil))
	end, function(Action, Listener)
		-- upvalues: Tbl (copy), InputEndedConnection (ref), UserInputService (copy), onEnded (copy)
		local config = { action = Action, listener = Listener }
		Tbl[config] = true
		
		if InputEndedConnection == nil then
			InputEndedConnection = UserInputService.InputEnded:Connect(onEnded)
		end
		return function()
			-- upvalues: Tbl (upval), config (copy), InputEndedConnection (upval)
			Tbl[config] = nil
			local Connection = InputEndedConnection
			
			if next(Tbl) == nil and Connection ~= nil then
				Connection:Disconnect()
				InputEndedConnection = nil
			end
		end
	end, function()
		-- upvalues: Tbl (copy), InputEndedConnection (ref)
		table.clear(Tbl)
		local Connection = InputEndedConnection
		InputEndedConnection = nil
		
		if Connection ~= nil then
			Connection:Disconnect()
		end
	end
end

local function getConnectedGamepadKinds()
	-- upvalues: ActionMapModule (copy)
	local UserInputService = game:GetService("UserInputService")
	local TvRemoteSelectKeyResult = ActionMapModule.tvRemoteSelectKey(false)
	local List = {}
	
	for _, connectedGamepad in UserInputService:GetConnectedGamepads() do
		table.insert(List, if UserInputService:GamepadSupports(connectedGamepad, TvRemoteSelectKeyResult) then "tv_remote" else "full_gamepad")
	end
	return List
end

local function getIsGamepadConnected(): boolean
	return #game:GetService("UserInputService"):GetConnectedGamepads() > 0
end

local function getGamepadGlyphs(): string
	-- upvalues: ActionMapModule (copy)
	return if game:GetService("UserInputService"):GetStringForKeyCode(ActionMapModule.gamepadFamilyProbeKey) == "ButtonCross" then "PlayStation" else "Xbox"
end

return function()
	-- upvalues: CreateTextBoxFocusedModule (copy), CreateLastInputModeModule (copy), createActionInput (copy), CreateTouchEnabledModule (copy), createPreferredInput (copy), createLastInput (copy), createGamepadCursorEnabled (copy), createIsTvRemote (copy), createIsMicroGamepadPreferred (copy), createSpatial (copy), SignalsModule (copy), getConnectedGamepadKinds (copy), getIsGamepadConnected (copy), getGamepadGlyphs (copy)
	local TextBoxFocusedModule, TextBoxFocusedModule2, TextBoxFocusedModule3, TextBoxFocusedModule4 = CreateTextBoxFocusedModule()
	local LastInputModeModule = CreateLastInputModeModule(TextBoxFocusedModule)
	local ActionInput, ActionInput2, ActionInput3 = createActionInput()
	local TouchEnabledModule, TouchEnabledModule2 = CreateTouchEnabledModule()
	local PreferredInput, PreferredInput2 = createPreferredInput()
	local LastInput, LastInput2 = createLastInput(PreferredInput)
	local GamepadCursorEnabled, GamepadCursorEnabled2 = createGamepadCursorEnabled()
	local IsTvRemote, IsTvRemote2, IsTvRemote3 = createIsTvRemote()
	local IsMicroGamepadPreferred, IsMicroGamepadPreferred2 = createIsMicroGamepadPreferred()
	local Spatial, Spatial2 = createSpatial()
	
	return {
		getLastInputMode = LastInputModeModule.get,
		getFocusTriggerKey = LastInputModeModule.triggerKey,
		getLastInputMethod = LastInputModeModule.method,
		getLastInputGroup = LastInputModeModule.group,
		getTouchEnabled = TouchEnabledModule,
		getPreferredInput = PreferredInput,
		getIsDirectional = function(p1): boolean
			-- upvalues: PreferredInput (copy)
			return PreferredInput(p1) == "Directional"
		end,
		getLastInput = LastInput,
		getGamepadCursorEnabled = GamepadCursorEnabled,
		getIsTvRemote = IsTvRemote,
		onIsTvRemoteChecked = IsTvRemote2,
		getIsMicroGamepadPreferred = IsMicroGamepadPreferred,
		getTextBoxFocused = TextBoxFocusedModule,
		getFocusedTextBox = TextBoxFocusedModule2,
		onTextBoxFocusEvent = TextBoxFocusedModule3,
		isActionHeld = ActionInput,
		onActionReleased = ActionInput2,
		getConnectedGamepadKinds = getConnectedGamepadKinds,
		getIsGamepadConnected = getIsGamepadConnected,
		getGamepadGlyphs = getGamepadGlyphs,
		getShowsHoverControls = SignalsModule.createComputed(function(p1)
			-- upvalues: LastInput (copy), Spatial (copy)
			return LastInput(p1) == "Pointer" or Spatial(p1)
		end),
		getUsesSpatialLayout = Spatial,
		destroy = function()
			-- upvalues: LastInputModeModule (copy), ActionInput3 (copy), TextBoxFocusedModule4 (copy), TouchEnabledModule2 (copy), PreferredInput2 (copy), LastInput2 (copy), GamepadCursorEnabled2 (copy), IsTvRemote3 (copy), IsMicroGamepadPreferred2 (copy), Spatial2 (copy)
			LastInputModeModule.destroy()
			ActionInput3()
			TextBoxFocusedModule4()
			TouchEnabledModule2()
			PreferredInput2()
			LastInput2()
			GamepadCursorEnabled2()
			IsTvRemote3()
			IsMicroGamepadPreferred2()
			Spatial2()
		end
	}
end