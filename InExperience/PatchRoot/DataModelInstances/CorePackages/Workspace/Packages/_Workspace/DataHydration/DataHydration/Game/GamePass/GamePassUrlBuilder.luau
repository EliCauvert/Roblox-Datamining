-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = HttpModule.Url
local NewUrlBuilder = UrlBuilder.new({
	path = "game-passes/v1/universes/{universeId}/game-passes",
	query = "pageSize=50&passView=Full",
	base = Url.APIS_URL
})
local NewUrlBuilder1 = UrlBuilder.new({
	path = "game-passes/v1/game-passes/{gamePassId}",
	base = Url.APIS_URL
})

return {
	REVOKE_OWNERSHIP_ENDPOINT = "game-passes/v1/game-passes/...:revokeOwnership",
	buildGamePassesUrl = NewUrlBuilder,
	buildRevokeOwnershipUrl = function(GamePassId): string
		-- upvalues: NewUrlBuilder1 (copy)
		return NewUrlBuilder1({ gamePassId = GamePassId }) .. ":revokeOwnership"
	end
}