-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local AmpUpsellModule = require(Parent.AmpUpsell)
local AccessResponseEnum = AmpUpsellModule.AmpEnums.AccessResponseEnum
local ActionStatusEnum = AmpUpsellModule.AmpEnums.ActionStatusEnum
local ActionTypeEnum = AmpUpsellModule.AmpEnums.ActionTypeEnum
local AgeCheckUpsellDismissedData = require(Parent.GameDetail).AgeCheckUpsellDismissedData

return function(Granted, p1)
	-- upvalues: AccessResponseEnum (copy), ActionTypeEnum (copy), ActionStatusEnum (copy), AgeCheckUpsellDismissedData (copy)
	if Granted == AccessResponseEnum.Granted and p1 and p1[ActionTypeEnum.AgeEstimation] == ActionStatusEnum.Success then
		AgeCheckUpsellDismissedData.setAgeCheckUpsellDismissed()
	end
end