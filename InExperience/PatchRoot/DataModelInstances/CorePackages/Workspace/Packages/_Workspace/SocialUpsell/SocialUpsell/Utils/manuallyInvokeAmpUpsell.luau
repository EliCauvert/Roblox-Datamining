-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local AmpUpsellModule = require(SocialUpsell.Parent.AmpUpsell)
local InExpAmpWizardController = AmpUpsellModule.InExpAmpWizardController
local AccessResponseEnum = AmpUpsellModule.AmpEnums.AccessResponseEnum
local DefaultFaeEntryPointEventCtx = require(SocialUpsell.Constants).DEFAULT_FAE_ENTRY_POINT_EVENT_CTX
local FStringCommsFAEFeatureNameModule = require(SocialUpsell.Flag.FStringCommsFAEFeatureName)
local FStringCommsFAENamespaceModule = require(SocialUpsell.Flag.FStringCommsFAENamespace)

return function(p1, Callback, Callback1)
	-- upvalues: DefaultFaeEntryPointEventCtx (copy), InExpAmpWizardController (copy), FStringCommsFAEFeatureNameModule (copy), AccessResponseEnum (copy), FStringCommsFAENamespaceModule (copy)
	return InExpAmpWizardController.OpenAmpWizardContainerInExp(FStringCommsFAEFeatureNameModule, function(Granted, _)
		-- upvalues: AccessResponseEnum (upval), Callback (copy), Callback1 (copy)
		if Granted == AccessResponseEnum.Granted then
			if Callback then
				Callback()
			end
		elseif Callback1 then
			Callback1()
		end
	end, nil, p1 or DefaultFaeEntryPointEventCtx, nil, FStringCommsFAENamespaceModule)
end