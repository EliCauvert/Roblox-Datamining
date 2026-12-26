-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Gifting = script:FindFirstAncestor("Gifting")
local Parent = Gifting.Parent
local PromiseModule = require(Parent.Promise)
local TModule = require(Parent.t)
local GiftErrorModelModule = require(Gifting.Models.GiftErrorModel)
local PendingGiftsResponseModelModule = require(Gifting.Models.PendingGiftsResponseModel)
local FetchGiftingModule = require(Gifting.WebApi.fetchGifting)
local UrlsModule = require(Gifting.WebApi.Urls)
local _ = require(Gifting.Types)
local OptionalResult = TModule.optional(TModule.intersection(TModule.integer, TModule.numberPositive))

return function(p1, p2, Network)
	-- upvalues: OptionalResult (copy), PromiseModule (copy), GiftErrorModelModule (copy), FetchGiftingModule (copy), UrlsModule (copy), PendingGiftsResponseModelModule (copy)
	local OptionalResultResult, OptionalResultResult2 = OptionalResult(p1)
	
	if OptionalResultResult then
		return FetchGiftingModule({
			method = "GET",
			analyticsKey = "gifting.pending",
			network = Network,
			url = UrlsModule.pending(p1, p2),
			decode = PendingGiftsResponseModelModule.format
		})
	else
		return PromiseModule.reject(GiftErrorModelModule.invalidRequest(`limit: {OptionalResultResult2}`))
	end
end