-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceCatalog").Models.CatalogV2SearchItemDetails)

return function(Tbl, RequiredPropertyFilters)
	if RequiredPropertyFilters == nil or #RequiredPropertyFilters == 0 then
		return Tbl
	else
		local Copy = table.clone(Tbl)
		Copy.requiredPropertyFilters = RequiredPropertyFilters
		
		return Copy
	end
end