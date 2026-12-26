-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent

return {
	buildStatusesUrl = require(Parent.UrlBuilder).UrlBuilder.new({
		path = "game-transactions/v1/receipts",
		query = "playerId={playerId}&placeId={placeId}&status=pending&locationType=ExperienceDetailPage",
		base = require(Parent.Http).Url.APIS_URL
	})
}