-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local DebugPrintModule = require(script.Parent.debugPrint)
local InputBindingKindModule = require(script.Parent.InputBindingKind)
local ConfigModule = require(script.Parent.Config)
local Set = {
	[Enum.UserInputType.Keyboard] = true,
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true
}
local T = {}

local function initializeEngineGamepadState()
	return {
		gamepadConnectedConnection = nil,
		gamepadDisconnectedConnection = nil,
		onStepConnections = 0,
		primaryGamepadState = {}
	}
end

local function getEngineState(Key) --[[ Line: 35 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: T (copy)
	if T[Key] == nil then
		T[Key] = {
			gamepadConnectedConnection = nil,
			gamepadDisconnectedConnection = nil,
			onStepConnections = 0,
			primaryGamepadState = {}
		}
	end
	return T[Key]
end

local function updatePrimaryGamepad(p1)
	-- upvalues: T (copy), getEngineState (copy)
	local EngineState = getEngineState(p1)
	local Gamepad1 = Enum.UserInputType.Gamepad1
	
	for _, Value in ipairs(p1.getNavigationGamepads()) do
		if p1.getGamepadConnected(Value) then
			Gamepad1 = Value
			break
		end
	end
	local GamepadState = p1.getGamepadState(Gamepad1)
	EngineState.primaryGamepadState = {}
	
	for _, Input in ipairs(GamepadState) do
		EngineState.primaryGamepadState[Input.KeyCode] = Input
	end
end

local function getInputEvent(p2, p3)
	-- upvalues: DebugPrintModule (copy)
	return function(Input)
		-- upvalues: p3 (copy), DebugPrintModule (upval), p2 (copy)
		if p3(Input) then
			DebugPrintModule("[EVENT] Process input: ", Input.KeyCode, "-", Input.UserInputState)
			p2(Input)
		end
	end
end

local function wrapWithGamepadStateListener(p2, Connection)
	-- upvalues: T (copy), updatePrimaryGamepad (copy), getEngineState (copy)
	local EngineState = getEngineState(p2)
	
	if EngineState.onStepConnections == 0 then
		updatePrimaryGamepad(p2)
		EngineState.gamepadConnectedConnection = p2.subscribeToGamepadConnected(function()
			-- upvalues: updatePrimaryGamepad (upval), p2 (copy)
			updatePrimaryGamepad(p2)
		end)
		EngineState.gamepadDisconnectedConnection = p2.subscribeToGamepadDisconnected(function()
			-- upvalues: updatePrimaryGamepad (upval), p2 (copy)
			updatePrimaryGamepad(p2)
		end)
	end
	EngineState.onStepConnections += 1
	
	return function()
		-- upvalues: Connection (copy), EngineState (copy)
		Connection:Disconnect()
		EngineState.onStepConnections -= 1
		
		if EngineState.onStepConnections == 0 then
			EngineState.gamepadConnectedConnection:Disconnect()
			EngineState.gamepadConnectedConnection = nil
			EngineState.gamepadDisconnectedConnection:Disconnect()
			EngineState.gamepadDisconnectedConnection = nil
		end
	end
end

local function makeInputBinding(Kind)
	return function(KeyCode, Action, Meta)
		-- upvalues: Kind (copy)
		assert(typeof(KeyCode) == "EnumItem" and KeyCode.EnumType == Enum.KeyCode, "Invalid argument #1: expected a member of Enum.KeyCode")
		assert(typeof(Action) == "function", "Invalid argument #2: expected a function")
		
		return {
			kind = Kind,
			keyCode = KeyCode,
			action = Action,
			meta = Meta
		}
	end
end

local Begin = InputBindingKindModule.Begin

local function OnBegin(KeyCode, Action, Meta)
	-- upvalues: Begin (copy)
	assert(typeof(KeyCode) == "EnumItem" and KeyCode.EnumType == Enum.KeyCode, "Invalid argument #1: expected a member of Enum.KeyCode")
	assert(typeof(Action) == "function", "Invalid argument #2: expected a function")
	
	return {
		kind = Begin,
		keyCode = KeyCode,
		action = Action,
		meta = Meta
	}
end

local End = InputBindingKindModule.End

local function OnEnd(KeyCode, Action, Meta)
	-- upvalues: End (copy)
	assert(typeof(KeyCode) == "EnumItem" and KeyCode.EnumType == Enum.KeyCode, "Invalid argument #1: expected a member of Enum.KeyCode")
	assert(typeof(Action) == "function", "Invalid argument #2: expected a function")
	
	return {
		kind = End,
		keyCode = KeyCode,
		action = Action,
		meta = Meta
	}
end

local Step = InputBindingKindModule.Step

return {
	getUniqueKey = function(p2): string
		return if p2.keyCode then tostring(p2.kind) .. "-" .. tostring(p2.keyCode) else tostring(p2.kind)
	end,
	connectToEvent = function(p2, p3)
		-- upvalues: ConfigModule (copy), InputBindingKindModule (copy), Set (copy), DebugPrintModule (copy), T (copy), wrapWithGamepadStateListener (copy), getEngineState (copy)
		local function matchesBindingKeyCode(Input): boolean
			-- upvalues: ConfigModule (upval), p2 (copy)
			return if ConfigModule.DebugKeyboardBindings and table.find(ConfigModule.DebugKeyboardBindings[p2.keyCode] or {}, Input.KeyCode) then true else Input.KeyCode == p2.keyCode
		end
		
		if p2.kind == InputBindingKindModule.Begin then
			local function matchInput(Input)
				-- upvalues: Set (upval), ConfigModule (upval), p2 (copy)
				local Entry = Set[Input.UserInputType]
				
				if Entry then
					Entry = false
					
					if Input.UserInputState == Enum.UserInputState.Begin then
						if ConfigModule.DebugKeyboardBindings and table.find(ConfigModule.DebugKeyboardBindings[p2.keyCode] or {}, Input.KeyCode) then
							return true
						end
						Entry = Input.KeyCode == p2.keyCode
					end
				end
				return Entry
			end
			
			local Action = p2.action
			local SubscribeToInputBeganResult = p3.subscribeToInputBegan(function(Input)
				-- upvalues: matchInput (copy), DebugPrintModule (upval), Action (copy)
				if matchInput(Input) then
					DebugPrintModule("[EVENT] Process input: ", Input.KeyCode, "-", Input.UserInputState)
					Action(Input)
				end
			end)
			
			return function()
				-- upvalues: SubscribeToInputBeganResult (copy)
				SubscribeToInputBeganResult:Disconnect()
			end
		end
		if p2.kind == InputBindingKindModule.End then
			local function matchInput1(Input)
				-- upvalues: Set (upval), ConfigModule (upval), p2 (copy)
				local Entry = Set[Input.UserInputType]
				
				if Entry then
					Entry = false
					
					if Input.UserInputState == Enum.UserInputState.End then
						if ConfigModule.DebugKeyboardBindings and table.find(ConfigModule.DebugKeyboardBindings[p2.keyCode] or {}, Input.KeyCode) then
							return true
						end
						Entry = Input.KeyCode == p2.keyCode
					end
				end
				return Entry
			end
			
			local ActionFunction = p2.action
			local SubscribeToInputEndedResult = p3.subscribeToInputEnded(function(Input)
				-- upvalues: matchInput1 (copy), DebugPrintModule (upval), ActionFunction (copy)
				if matchInput1(Input) then
					DebugPrintModule("[EVENT] Process input: ", Input.KeyCode, "-", Input.UserInputState)
					ActionFunction(Input)
				end
			end)
			
			return function()
				-- upvalues: SubscribeToInputEndedResult (copy)
				SubscribeToInputEndedResult:Disconnect()
			end
		end
		if p2.kind == InputBindingKindModule.Step then
			local EngineState = getEngineState(p3)
			
			return (wrapWithGamepadStateListener(p3, (p3.subscribeToRenderStepped(function(p4)
				-- upvalues: p2 (copy), EngineState (copy)
				p2.action(EngineState.primaryGamepadState[p2.keyCode], p4)
			end))))
		else
			if p2.kind ~= InputBindingKindModule.MoveStep then
				return nil
			end
			local EngineState1 = getEngineState(p3)
			
			return (wrapWithGamepadStateListener(p3, (p3.subscribeToRenderStepped(function(p4)
				-- upvalues: EngineState1 (copy), p2 (copy)
				p2.action({
					[Enum.KeyCode.Thumbstick1] = EngineState1.primaryGamepadState[Enum.KeyCode.Thumbstick1],
					[Enum.KeyCode.DPadUp] = EngineState1.primaryGamepadState[Enum.KeyCode.DPadUp],
					[Enum.KeyCode.DPadDown] = EngineState1.primaryGamepadState[Enum.KeyCode.DPadDown],
					[Enum.KeyCode.DPadLeft] = EngineState1.primaryGamepadState[Enum.KeyCode.DPadLeft],
					[Enum.KeyCode.DPadRight] = EngineState1.primaryGamepadState[Enum.KeyCode.DPadRight]
				}, p4)
			end))))
		end
	end,
	PublicInterface = {
		onBegin = OnBegin,
		onEnd = OnEnd,
		onStep = function(KeyCode, Action, Meta)
			-- upvalues: Step (copy)
			assert(typeof(KeyCode) == "EnumItem" and KeyCode.EnumType == Enum.KeyCode, "Invalid argument #1: expected a member of Enum.KeyCode")
			assert(typeof(Action) == "function", "Invalid argument #2: expected a function")
			
			return {
				kind = Step,
				keyCode = KeyCode,
				action = Action,
				meta = Meta
			}
		end,
		onMoveStep = function(Action)
			-- upvalues: InputBindingKindModule (copy)
			return { kind = InputBindingKindModule.MoveStep, action = Action }
		end
	}
}