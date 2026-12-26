-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CatalogUrlModule = require(script:FindFirstAncestor("CatalogNetworking").CATALOG_URL)

return function(Callback, p1)
	-- upvalues: CatalogUrlModule (copy)
	return Callback(`{CatalogUrlModule}/v1/catalog/items/{p1}/details?itemType=bundle`, "GET", {}):andThen(function(Result)
		-- upvalues: p1 (copy)
		local ResponseBody = Result.responseBody
		
		return if ResponseBody then { id = tostring(p1), owned = ResponseBody.owned == true } else nil
	end):catch(function(Err)
		-- upvalues: p1 (copy)
		warn("[CatalogNetworking] fetchBundleOwnership failed for bundle", p1, ":", (tostring(Err)))
		
		return nil
	end)
end