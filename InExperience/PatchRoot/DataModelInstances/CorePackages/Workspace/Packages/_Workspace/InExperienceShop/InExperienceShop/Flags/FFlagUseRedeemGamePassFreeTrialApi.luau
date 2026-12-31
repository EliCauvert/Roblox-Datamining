local SharedFlagsModule = require(script:FindFirstAncestor("InExperienceShop").Parent.SharedFlags)

return game:DefineFastFlag("UseRedeemGamePassFreeTrialApi", false) and (game:GetEngineFeature("EnableGetPassOwnershipApi") and SharedFlagsModule.FFlagUseGetGamePassOwnershipApi)