-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local CryoModule = require(script.Parent.Parent.Parent.Cryo)
local CreateSignalModule = require(script.Parent.Parent.createSignal)
local Module = {}
Module.__index = Module
local Set = {
	[Enum.UserInputType.Gamepad1] = true,
	[Enum.UserInputType.Gamepad2] = true,
	[Enum.UserInputType.Gamepad3] = true,
	[Enum.UserInputType.Gamepad4] = true,
	[Enum.UserInputType.Gamepad5] = true,
	[Enum.UserInputType.Gamepad6] = true,
	[Enum.UserInputType.Gamepad7] = true,
	[Enum.UserInputType.Gamepad8] = true,
	[Enum.UserInputType.Keyboard] = true
}
local List = {
	Enum.KeyCode.Thumbstick2, Enum.KeyCode.DPadDown, Enum.KeyCode.DPadUp,
	Enum.KeyCode.ButtonL3, Enum.KeyCode.ButtonL2, Enum.KeyCode.DPadRight,
	Enum.KeyCode.ButtonR1, Enum.KeyCode.ButtonSelect, Enum.KeyCode.ButtonStart,
	Enum.KeyCode.ButtonY, Enum.KeyCode.DPadLeft, Enum.KeyCode.ButtonR2,
	Enum.KeyCode.ButtonR3, Enum.KeyCode.ButtonX, Enum.KeyCode.Thumbstick1,
	Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonL1
}
local Map = {
	[Enum.KeyCode.DPadUp] = "NextSelectionUp",
	[Enum.KeyCode.Up] = "NextSelectionUp",
	[Enum.KeyCode.DPadDown] = "NextSelectionDown",
	[Enum.KeyCode.Down] = "NextSelectionDown",
	[Enum.KeyCode.DPadLeft] = "NextSelectionLeft",
	[Enum.KeyCode.Left] = "NextSelectionLeft",
	[Enum.KeyCode.DPadRight] = "NextSelectionRight",
	[Enum.KeyCode.Right] = "NextSelectionRight"
}

local function defaultInputObject(KeyCode)
	return {
		KeyCode = KeyCode,
		Delta = Vector3.new(),
		Position = Vector3.new(),
		UserInputType = Enum.UserInputType.Gamepad1,
		UserInputState = Enum.UserInputState.End
	}
end

local function wrapDisconnector(Disconnect)
	return { Disconnect = Disconnect }
end

function Module.new()
	-- upvalues: CreateSignalModule (copy), Module (copy), CryoModule (copy)
	local Meta = setmetatable({
		__mockSelected = nil,
		__interface = nil,
		__connectedGamepads = {},
		__gamepadStates = {},
		__selectionChangedSignal = CreateSignalModule(),
		__inputSignal = CreateSignalModule(),
		__renderStepped = CreateSignalModule(),
		__gamepadConnected = CreateSignalModule(),
		__gamepadDisconnected = CreateSignalModule()
	}, Module)
	local Methods = {
		getSelection = function()
			-- upvalues: Meta (copy)
			return Meta.__mockSelected
		end,
		setSelection = function(p1)
			-- upvalues: Meta (copy)
			Meta.__mockSelected = p1
			Meta.__selectionChangedSignal:fire()
		end,
		getGamepadConnected = function(p1)
			-- upvalues: Meta (copy)
			return Meta.__connectedGamepads[p1] or false
		end,
		getGamepadState = function(p1)
			-- upvalues: Meta (copy)
			if Meta.__gamepadStates[p1] == nil then
				Meta:__initializeGamepadState(p1)
			end
			return Meta.__gamepadStates[p1]
		end,
		getNavigationGamepads = function(_)
			-- upvalues: CryoModule (upval), Meta (copy)
			return CryoModule.Dictionary.keys(Meta.__connectedGamepads)
		end,
		subscribeToSelectionChanged = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__selectionChangedSignal:subscribe(p1) }
		end,
		subscribeToInputBegan = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__inputSignal:subscribe(p1) }
		end,
		subscribeToInputChanged = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__inputSignal:subscribe(p1) }
		end,
		subscribeToInputEnded = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__inputSignal:subscribe(p1) }
		end,
		subscribeToRenderStepped = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__renderStepped:subscribe(p1) }
		end,
		subscribeToGamepadConnected = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__gamepadConnected:subscribe(p1) }
		end,
		subscribeToGamepadDisconnected = function(p1)
			-- upvalues: Meta (copy)
			return { Disconnect = Meta.__gamepadDisconnected:subscribe(p1) }
		end
	}
	Meta.__interface = Methods
	
	return Meta, Methods
end

function Module:__initializeGamepadState(p1)
	-- upvalues: CryoModule (copy), List (copy)
	self.__gamepadStates[p1] = CryoModule.List.map(List, function(KeyCode)
		return {
			KeyCode = KeyCode,
			Delta = Vector3.new(),
			Position = Vector3.new(),
			UserInputType = Enum.UserInputType.Gamepad1,
			UserInputState = Enum.UserInputState.End
		}
	end)
end

function Module:simulateSelectionChanged(p1)
	self.__mockSelected = p1
	self.__selectionChangedSignal:fire()
end

function Module:simulateInput(p1)
	-- upvalues: CryoModule (copy), Set (copy), Map (copy)
	local JoinResult = CryoModule.Dictionary.join({
		Delta = Vector3.new(),
		Position = Vector3.new(),
		UserInputType = Enum.UserInputType.Gamepad1
	}, p1)
	assert(typeof(JoinResult.KeyCode) == "EnumItem" and JoinResult.KeyCode.EnumType == Enum.KeyCode, "Invalid inputObject.KeyCode: expected a member of Enum.KeyCode")
	assert(Set[JoinResult.UserInputType], "Invalid inputObject.UserInputType")
	local KeyCode = JoinResult.KeyCode
	local Entry = Map[KeyCode]
	
	if Entry ~= nil and self.__interface.getSelection() ~= nil then
		self.__interface.setSelection(self.__interface.getSelection()[Entry])
	end
	if JoinResult.UserInputType ~= Enum.UserInputType.Keyboard then
		local UserInputType = JoinResult.UserInputType
		
		if not self.__connectedGamepads[UserInputType] then
			self:connectGamepad(UserInputType)
		end
		local GamepadState = self.__gamepadStates[UserInputType]
		local Where = CryoModule.List.findWhere(GamepadState, function(Input): boolean
			-- upvalues: KeyCode (copy)
			return Input.KeyCode == KeyCode
		end)
		
		if Where == nil then
			error(("Invalid InputObject: KeyCode %s is not possible on %s"):format(tostring(KeyCode), (tostring(UserInputType))), 2)
		end
		for i, Value in pairs(JoinResult) do
			GamepadState[Where][i] = Value
		end
	end
	self.__inputSignal:fire(JoinResult)
end

function Module:renderStep(p2: number)
	if p2 == nil then
		p2 = 1 / 30
	end
	self.__renderStepped:fire(p2)
end

function Module:connectGamepad(UserInputType)
	assert(typeof(UserInputType) == "EnumItem" and UserInputType.EnumType == Enum.UserInputType, "Invalid argument #1: expected a member of Enum.UserInputType")
	self.__connectedGamepads[UserInputType] = true
	self:__initializeGamepadState(UserInputType)
	self.__gamepadConnected:fire(UserInputType)
end

function Module:disconnectGamepad(p2)
	assert(typeof(p2) == "EnumItem" and p2.EnumType == Enum.UserInputType, "Invalid argument #1: expected a member of Enum.UserInputType")
	self.__connectedGamepads[p2] = nil
	self.__gamepadDisconnected:fire(p2)
end

return Module