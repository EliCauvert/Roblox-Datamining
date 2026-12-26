-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsReactModule = require(Parent.SignalsReact)
local GetPresetChatStoreModule = require(ExpChat.Stores.GetPresetChatStore)
local ConstantsModule = require(script.Parent.Constants)
local FFlagExpChatPresetChatGamepadEnabledModule = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput

local function isTouchDevice(): boolean --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	return UserInputService.TouchEnabled and not UserInputService.MouseEnabled
end

return function()
	-- upvalues: GetPresetChatStoreModule (copy), SignalsReactModule (copy), ConstantsModule (copy), FFlagExpChatPresetChatGamepadEnabledModule (copy), UserInputService (copy), FFlagLuaSupportMicroGamepadPreferredInput (copy), isTouchDevice (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetPresetChatStoreModule(false).getLayoutModeOverride)
	
	if UseSignalStateResult == ConstantsModule.LayoutMode.Tray or UseSignalStateResult == ConstantsModule.LayoutMode.FlyOut then
		return UseSignalStateResult
	elseif FFlagExpChatPresetChatGamepadEnabledModule and (UserInputService.PreferredInput == Enum.PreferredInput.Gamepad or FFlagLuaSupportMicroGamepadPreferredInput and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad) then
		return ConstantsModule.LayoutMode.FlyOut
	else
		local IsTouchDevice: boolean = isTouchDevice()
		
		return if IsTouchDevice then ConstantsModule.LayoutMode.Tray else ConstantsModule.LayoutMode.FlyOut
	end
end