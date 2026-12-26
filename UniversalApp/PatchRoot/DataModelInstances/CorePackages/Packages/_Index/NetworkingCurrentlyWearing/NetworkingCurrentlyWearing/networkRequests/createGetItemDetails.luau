-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local DashModule = require(script:FindFirstAncestor("NetworkingCurrentlyWearing").Parent.Dash)
local CatalogUrlModule = require(script.Parent.Parent.CATALOG_URL)

return function(p1)
	-- upvalues: CatalogUrlModule (copy), DashModule (copy)
	return p1.roduxNetworking.POST({ Name = "GetItemDetails" }, function(Callback, p2)
		-- upvalues: CatalogUrlModule (upval), DashModule (upval)
		return Callback(CatalogUrlModule):path("v1"):path("catalog"):path("items"):path("details"):body({
			items = DashModule.map(p2, function(Id)
				return { itemType = "Asset", id = Id }
			end)
		})
	end)
end