-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceExperiments").Parent
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local IXPUtilsModule = require(Parent.IXPUtils)
local AXPrefetchMarketplaceIXP5 = game:DefineFastFlag("AXPrefetchMarketplaceIXP5", false)
local AXPrefetchMarketplaceIXPEnabledForAll5 = game:DefineFastFlag("AXPrefetchMarketplaceIXPEnabledForAll5", false)

return IXPUtilsModule.defineIXPTest({
	name = "AvatarMarketplace.UA.PrefetchMarketplace",
	recordExposure = false,
	layer = AppUserLayers.AvatarExperienceUAMarketplaceView,
	getIsUserInExperiment = function(p1): boolean
		return p1.enableMarketplacePrefetch ~= nil
	end,
	getDependentFlagsEnabled = function(): boolean
		return true
	end,
	getEnabledFlag = function()
		-- upvalues: AXPrefetchMarketplaceIXP5 (copy)
		return AXPrefetchMarketplaceIXP5
	end,
	getEnabledForAllFlag = function()
		-- upvalues: AXPrefetchMarketplaceIXPEnabledForAll5 (copy)
		return AXPrefetchMarketplaceIXPEnabledForAll5
	end,
	variables = {
		UserIsInExperiment = function(p1, p2)
			return p2 or p1.enableMarketplacePrefetch ~= nil
		end,
		EnabledForUser = function(p1, p2)
			return p2 or (p1.enableMarketplacePrefetch or false)
		end
	}
})