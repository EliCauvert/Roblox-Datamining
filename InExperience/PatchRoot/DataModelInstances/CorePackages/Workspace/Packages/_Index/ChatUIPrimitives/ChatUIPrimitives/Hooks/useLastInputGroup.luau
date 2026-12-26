-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local InputTypeModule = require(Parent.InputType)
local GetInputGroupFunction = InputTypeModule.getInputGroup
local InputTypeConstants = InputTypeModule.InputTypeConstants
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function getInitialInputGroup(UserInputService) --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (copy), InputTypeConstants (copy)
	return if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad or FFlagLuaSupportMicroGamepadPreferredInput and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad then InputTypeConstants.Gamepad elseif UserInputService.TouchEnabled then InputTypeConstants.Touch else InputTypeConstants.MouseAndKeyboard
end

return function(p1)
	-- upvalues: UserInputService (copy), ReactModule (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), InputTypeConstants (copy), GetInputGroupFunction (copy), getInitialInputGroup (copy)
	local p2 = p1 or UserInputService
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: p2 (copy), FFlagLuaSupportMicroGamepadPreferredInput (upval), InputTypeConstants (upval), getInitialInputGroup (upval)
		return getInitialInputGroup(p2)
	end)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UseStateResult2 (copy), GetInputGroupFunction (upval)
		local LastInputTypeChangedConnection = p2.LastInputTypeChanged:Connect(function(LastInputType)
			-- upvalues: UseStateResult2 (upval), GetInputGroupFunction (upval)
			UseStateResult2(GetInputGroupFunction(LastInputType))
		end)
		
		return function()
			-- upvalues: LastInputTypeChangedConnection (copy)
			LastInputTypeChangedConnection:Disconnect()
		end
	end, { p2 })
	
	return UseStateResult
end