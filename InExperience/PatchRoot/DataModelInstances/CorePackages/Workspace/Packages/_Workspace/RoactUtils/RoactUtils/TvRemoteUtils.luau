-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local UserInputService = require(Parent.MockableProxyServices).UserInputService
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local ButtonCenter = if game:GetEngineFeature("EnableMicroGamepadKeycodes") then Enum.KeyCode.ButtonCenter else Enum.KeyCode.Return

return {
	isTvRemoteDevice = function(): boolean
		-- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (copy), UserInputService (copy), ButtonCenter (copy)
		local IsPreferredInputMatch: boolean = FFlagLuaSupportMicroGamepadPreferredInput and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
		
		if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad and not IsPreferredInputMatch then
			return false
		end
		for _, ConnectedGamepad in UserInputService:GetConnectedGamepads() do
			if UserInputService:GamepadSupports(ConnectedGamepad, ButtonCenter) then
				return true
			end
		end
		return false
	end,
	isRealGamepadConnected = function(): boolean
		-- upvalues: UserInputService (copy), ButtonCenter (copy)
		for _, ConnectedGamepad in UserInputService:GetConnectedGamepads() do
			if not UserInputService:GamepadSupports(ConnectedGamepad, ButtonCenter) then
				return true
			end
		end
		return false
	end
}