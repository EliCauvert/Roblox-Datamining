-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.React)
local CatalogPageMonolithDependenciesContextModule = require(script.Parent.CatalogPageMonolithDependenciesContext)

return function()
	-- upvalues: ReactModule (copy), CatalogPageMonolithDependenciesContextModule (copy)
	local UseContextResult = ReactModule.useContext(CatalogPageMonolithDependenciesContextModule)
	assert(UseContextResult, "useCatalogPageMonolithDependencies must be used within a CatalogPageMonolithDependenciesContext.Provider")
	
	return UseContextResult
end