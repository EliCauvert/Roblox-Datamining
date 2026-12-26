-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BuilderIconPlatformUtilsModule = require(script.builderIconPlatformUtils)

return {
	Icon = require(script.Icon),
	IconVariant = require(script.IconVariant),
	Font = require(script.Font),
	Migration = require(script.Migration),
	getBuilderIconForKeycode = BuilderIconPlatformUtilsModule.getBuilderIconForKeycode,
	getBuilderIconForCurrentPlatform = BuilderIconPlatformUtilsModule.getBuilderIconForCurrentPlatform
}