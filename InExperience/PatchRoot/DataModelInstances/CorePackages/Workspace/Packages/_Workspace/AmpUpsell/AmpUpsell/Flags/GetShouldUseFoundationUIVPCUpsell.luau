-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local GetFFlagEnableVPCUpsellFoundationDialogHardeningModule = require(AmpUpsell.Flags.GetFFlagEnableVPCUpsellFoundationDialogHardening)
local GetFFlagEnableFoundationUIVPCUpsellForInExperienceModule = require(AmpUpsell.Flags.GetFFlagEnableFoundationUIVPCUpsellForInExperience)

return function(p1)
	-- upvalues: GetFFlagEnableVPCUpsellFoundationDialogHardeningModule (copy), GetFFlagEnableFoundationUIVPCUpsellForInExperienceModule (copy)
	return GetFFlagEnableVPCUpsellFoundationDialogHardeningModule() or GetFFlagEnableFoundationUIVPCUpsellForInExperienceModule() and p1
end