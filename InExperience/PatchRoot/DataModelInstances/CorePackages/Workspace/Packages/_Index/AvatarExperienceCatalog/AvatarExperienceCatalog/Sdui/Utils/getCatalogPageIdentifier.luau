-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ConstantsModule = require(script:FindFirstAncestor("AvatarExperienceCatalog").Sdui.Constants)
local Map = { ["catalog-tab:all"] = "catalog-tab:recommended" }

return function(p1): string
	-- upvalues: Map (copy), ConstantsModule (copy)
	return `{ConstantsModule.CatalogContentIdentifierPrefix}:{Map[p1] or p1}`
end