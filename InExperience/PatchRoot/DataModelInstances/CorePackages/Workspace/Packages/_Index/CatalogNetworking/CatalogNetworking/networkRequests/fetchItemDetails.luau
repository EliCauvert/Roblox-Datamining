-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpService = game:GetService("HttpService")
local CatalogUrlModule = require(script:FindFirstAncestor("CatalogNetworking").CATALOG_URL)

return function(Callback, Items)
	-- upvalues: HttpService (copy), CatalogUrlModule (copy)
	return Callback(`{CatalogUrlModule}/v1/catalog/items/details`, "POST", { postBody = HttpService:JSONEncode({ items = Items }) }):andThen(function(Result)
		return Result.responseBody
	end):catch(function(Err)
		warn("[CatalogNetworking] fetchItemDetails failed:", (tostring(Err)))
		
		return nil
	end)
end