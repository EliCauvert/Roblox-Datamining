-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local _ = require(script.Parent.MarketplaceItemFavoriteStoreTypes)
local MarketplaceItemFavoriteUrlBuilderModule = require(script.Parent.MarketplaceItemFavoriteUrlBuilder)

return function(p1, p2, p3)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), PromiseModule (copy), MarketplaceItemFavoriteUrlBuilderModule (copy), HttpRequestModule (copy), HttpService (copy)
	local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
	
	if LocalPlayerUserId then
		local FavoriteUrl = MarketplaceItemFavoriteUrlBuilderModule.buildFavoriteUrl(tostring(LocalPlayerUserId), p1, p2)
		
		return HttpRequestModule.config({
			requestFunction = function(p4, p5, p6)
				-- upvalues: HttpRequestModule (upval)
				return HttpRequestModule.requestFunctions.RequestInternal(p4, p5, p6)
			end
		})(FavoriteUrl, if p3 then "POST" else "DELETE", {
			postBody = if p3 then HttpService:JSONEncode({}) else nil
		})
	else
		return PromiseModule.reject({
			ClientError = "Missing or invalid local player ID",
			message = "Cannot update favorite status: missing or invalid local player ID"
		})
	end
end