-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local _ = require(script.Parent.MarketplaceItemFavoriteStoreTypes)
local MarketplaceItemFavoriteUrlBuilderModule = require(script.Parent.MarketplaceItemFavoriteUrlBuilder)

return function(p1, p2)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), PromiseModule (copy), MarketplaceItemFavoriteUrlBuilderModule (copy), HttpRequestModule (copy)
	local LocalPlayerUserId = GetLocalPlayerUserIdFunction()
	
	if LocalPlayerUserId then
		local FavoriteUrl = MarketplaceItemFavoriteUrlBuilderModule.buildFavoriteUrl(tostring(LocalPlayerUserId), p1, p2)
		
		return HttpRequestModule.config({
			requestFunction = function(p3, p4, p5)
				-- upvalues: HttpRequestModule (upval)
				return HttpRequestModule.requestFunctions.HttpRbxApi(p3, p4, p5)
			end
		})(FavoriteUrl, "GET")
	else
		return PromiseModule.reject({
			ClientError = "Missing or invalid local player ID",
			message = "Cannot fetch favorite status: missing or invalid local player ID"
		})
	end
end