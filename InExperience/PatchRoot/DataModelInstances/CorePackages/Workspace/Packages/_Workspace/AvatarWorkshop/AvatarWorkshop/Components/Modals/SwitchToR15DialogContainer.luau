local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local _ = require(AvatarWorkshop.Stores.Creators.createUiStateStore)
local GetAvatarStateStoreModule = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local GetUiStateStoreModule = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local SwitchToR15DialogModule = require(script.Parent.SwitchToR15Dialog)

return function()
	-- upvalues: UseSignalStateFunction (copy), GetAvatarStateStoreModule (copy), GetUiStateStoreModule (copy), ReactModule (copy), SwitchToR15DialogModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetAvatarStateStoreModule)
	local UseSignalStateResult1 = UseSignalStateFunction(GetUiStateStoreModule)
	local GetR15PromptFunction = UseSignalStateResult1.getR15Prompt
	local SetR15PromptFunction = UseSignalStateResult1.setR15Prompt
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: SetR15PromptFunction (copy)
		SetR15PromptFunction(nil)
	end, { SetR15PromptFunction })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: GetR15PromptFunction (copy), UseSignalStateResult (copy), SetR15PromptFunction (copy)
		local R15Prompt = GetR15PromptFunction(false)
		
		if R15Prompt ~= nil then
			UseSignalStateResult.setRigType(Enum.HumanoidRigType.R15)
			R15Prompt.onSwitch()
			SetR15PromptFunction(nil)
			
			return
		end
	end, {
		UseSignalStateResult,
		GetR15PromptFunction,
		SetR15PromptFunction
	})
	
	return if UseSignalStateFunction(GetR15PromptFunction) == nil then nil else ReactModule.createElement(SwitchToR15DialogModule, { onSwitch = UseResult1, onClose = UseResult })
end