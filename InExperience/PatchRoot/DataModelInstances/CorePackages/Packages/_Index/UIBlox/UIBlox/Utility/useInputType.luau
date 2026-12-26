-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local InputTypeModule = require(Parent.Enums.InputType)
local ReactModule = require(Parent1.React)
local UseEventConnectionFunction = require(Parent1.ReactUtils).useEventConnection
local Map = {
	[Enum.UserInputType.Gamepad1] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad2] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad3] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad4] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad5] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad6] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad7] = InputTypeModule.Gamepad,
	[Enum.UserInputType.Gamepad8] = InputTypeModule.Gamepad,
	[Enum.UserInputType.MouseButton1] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.MouseButton2] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.MouseButton3] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.MouseWheel] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.MouseMovement] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.Keyboard] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.TextInput] = InputTypeModule.MouseAndKeyboard,
	[Enum.UserInputType.Touch] = InputTypeModule.Touch
}

return function(p1)
	-- upvalues: UserInputService (copy), Map (copy), ReactModule (copy), UseEventConnectionFunction (copy)
	local p2 = p1 or UserInputService
	
	local function getLastInputType() --[[ Line: 50 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: p2 (copy), Map (upval)
		return Map[p2:GetLastInputType()]
	end
	
	local UseStateResult, UseStateResult2 = ReactModule.useState(getLastInputType())
	UseEventConnectionFunction(p2.LastInputTypeChanged, (ReactModule.useCallback(function(p3)
		-- upvalues: Map (upval), UseStateResult2 (copy)
		local Entry = Map[p3]
		
		if Entry ~= nil then
			UseStateResult2(Entry)
		end
	end)))
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), p2 (copy), Map (upval), getLastInputType (copy)
		UseStateResult2(getLastInputType())
	end, {})
	
	return UseStateResult
end