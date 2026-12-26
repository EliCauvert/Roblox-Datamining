-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SafeFlagsModule = require(script:FindFirstAncestor("FoundationImages").Parent.SafeFlags)

return {
	FoundationImagesWhitelistedIconAssets = SafeFlagsModule.createGetFString("FoundationImagesWhitelistedIconAssets", "")(),
	FoundationImagesLazyDeprecatedIcons = SafeFlagsModule.createGetFFlag("FoundationImagesLazyDeprecatedIcons")()
}