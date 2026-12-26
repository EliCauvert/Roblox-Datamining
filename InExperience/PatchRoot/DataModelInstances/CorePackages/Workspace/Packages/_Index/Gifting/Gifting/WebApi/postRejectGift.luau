-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Gifting = script:FindFirstAncestor("Gifting")
local FetchGiftingModule = require(Gifting.WebApi.fetchGifting)
local UrlsModule = require(Gifting.WebApi.Urls)
local _ = require(Gifting.Types)

return function(Body, Network)
	-- upvalues: FetchGiftingModule (copy), UrlsModule (copy)
	return FetchGiftingModule({
		method = "POST",
		analyticsKey = "gifting.reject",
		network = Network,
		url = UrlsModule.reject(),
		body = Body,
		decode = function()
			return {}
		end
	})
end