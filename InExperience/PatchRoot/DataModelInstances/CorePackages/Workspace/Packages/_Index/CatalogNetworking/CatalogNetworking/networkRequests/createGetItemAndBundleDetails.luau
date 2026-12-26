-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local CryoModule = require(CatalogNetworking.Parent.Cryo)
local CatalogUrlModule = require(CatalogNetworking.CATALOG_URL)

return function(p1)
	-- upvalues: CatalogUrlModule (copy), CryoModule (copy)
	return p1.roduxNetworking.POST("GetItemDetails", function(Callback, p2)
		-- upvalues: CatalogUrlModule (upval), CryoModule (upval)
		return Callback(CatalogUrlModule):path("v1"):path("catalog"):path("items"):path("details"):body({
			items = CryoModule.List.map(p2, function(p3)
				return { itemType = p3.itemType, id = p3.assetId }
			end)
		})
	end)
end