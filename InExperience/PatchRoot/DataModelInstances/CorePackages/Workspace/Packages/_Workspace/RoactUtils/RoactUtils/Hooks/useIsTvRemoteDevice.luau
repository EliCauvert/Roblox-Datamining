-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local UserInputService = require(Parent.MockableProxyServices).UserInputService
local ReactModule = require(Parent.React)
local FixIsTvRemoteDeviceOnDisconnect = game:DefineFastFlag("FixIsTvRemoteDeviceOnDisconnect", false)
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local ButtonCenter = if game:GetEngineFeature("EnableMicroGamepadKeycodes") then Enum.KeyCode.ButtonCenter else Enum.KeyCode.Return

return function()
	-- upvalues: ReactModule (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), UserInputService (copy), ButtonCenter (copy), FixIsTvRemoteDeviceOnDisconnect (copy)
	local UseResult = ReactModule.useCallback(function(): boolean
		-- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (upval), UserInputService (upval), ButtonCenter (upval)
		local IsPreferredInputMatch: boolean = FFlagLuaSupportMicroGamepadPreferredInput and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
		
		if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad and not IsPreferredInputMatch then
			return false
		end
		for _, ConnectedGamepad in ipairs(UserInputService:GetConnectedGamepads()) do
			if UserInputService:GamepadSupports(ConnectedGamepad, ButtonCenter) then
				return true
			end
		end
		return false
	end, {})
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: UseResult (copy)
		return UseResult()
	end)
	ReactModule.useEffect(function()
		-- upvalues: UserInputService (upval), UseStateResult2 (copy), UseResult (copy), FixIsTvRemoteDeviceOnDisconnect (upval)
		local GamepadConnectedConnection = UserInputService.GamepadConnected:Connect(function()
			-- upvalues: UseStateResult2 (upval), UseResult (upval)
			UseStateResult2(UseResult())
		end)
		local GamepadDisconnectedConnection = if FixIsTvRemoteDeviceOnDisconnect then UserInputService.GamepadDisconnected:Connect(function()
			-- upvalues: UseStateResult2 (upval), UseResult (upval)
			UseStateResult2(UseResult())
		end) else nil
		local Connection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function()
			-- upvalues: UseStateResult2 (upval), UseResult (upval)
			UseStateResult2(UseResult())
		end)
		UseStateResult2(UseResult())
		
		return function()
			-- upvalues: GamepadConnectedConnection (copy), FixIsTvRemoteDeviceOnDisconnect (upval), GamepadDisconnectedConnection (ref), Connection (copy)
			GamepadConnectedConnection:Disconnect()
			
			if FixIsTvRemoteDeviceOnDisconnect then
				GamepadDisconnectedConnection:Disconnect()
			end
			Connection:Disconnect()
		end
	end, { UseResult })
	
	return UseStateResult
end