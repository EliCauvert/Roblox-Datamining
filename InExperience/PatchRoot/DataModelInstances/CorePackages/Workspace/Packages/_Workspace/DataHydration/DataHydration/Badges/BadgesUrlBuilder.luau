-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = HttpModule.Url

return {
	buildBadgeRemoveUrl = function(AssetId)
		-- upvalues: UrlBuilder (copy), Url (copy)
		return UrlBuilder.new({ path = "v1/user/badges/{assetId}", base = Url.BADGES_URL })({ assetId = AssetId })
	end,
	BADGE_REMOVE_URL = UrlBuilder.new({ path = "v1/user/badges/", base = Url.BADGES_URL })()
}