-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Gifting = script:FindFirstAncestor("Gifting")
local FetchGiftingModule = require(Gifting.WebApi.fetchGifting)
local UrlsModule = require(Gifting.WebApi.Urls)
local _ = require(Gifting.Types)

return function(Body, Network)
	-- upvalues: FetchGiftingModule (copy), UrlsModule (copy)
	return FetchGiftingModule({
		method = "POST",
		analyticsKey = "gifting.purchase",
		network = Network,
		url = UrlsModule.purchase(),
		body = Body,
		decode = function()
			return {}
		end
	})
end