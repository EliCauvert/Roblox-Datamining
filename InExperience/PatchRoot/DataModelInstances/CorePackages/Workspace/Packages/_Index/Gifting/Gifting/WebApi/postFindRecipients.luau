-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Gifting = script:FindFirstAncestor("Gifting")
local FindRecipientsResponseModelModule = require(Gifting.Models.FindRecipientsResponseModel)
local FetchGiftingModule = require(Gifting.WebApi.fetchGifting)
local UrlsModule = require(Gifting.WebApi.Urls)
local _ = require(Gifting.Types)

return function(Body, Network)
	-- upvalues: FetchGiftingModule (copy), UrlsModule (copy), FindRecipientsResponseModelModule (copy)
	return FetchGiftingModule({
		method = "POST",
		analyticsKey = "gifting.find-recipients",
		network = Network,
		url = UrlsModule.findRecipients(),
		body = Body,
		decode = FindRecipientsResponseModelModule.format
	})
end