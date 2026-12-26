-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local ReactModule = require(AvatarExperienceCatalog.Parent.React)
local AXCatalogStoreContextModule = require(AvatarExperienceCatalog.Context.AXCatalogStoreContext)
local StoresModule = require(AvatarExperienceCatalog.Stores)

return function()
	-- upvalues: ReactModule (copy), AXCatalogStoreContextModule (copy), StoresModule (copy)
	local UseContextResult = ReactModule.useContext(AXCatalogStoreContextModule)
	
	if UseContextResult then
		return UseContextResult
	else
		warn("useAXCatalogStoreContext must be used within an AXCatalogStoreContext provider")
		
		return StoresModule()
	end
end