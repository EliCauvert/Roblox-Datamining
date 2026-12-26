-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.React)
local CatalogItemGroupSortViewModule = require(script.Parent.CatalogItemGroupSortView)
local UseCatalogItemGroupSortViewModelModule = require(script.Parent.useCatalogItemGroupSortViewModel)

return ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: UseCatalogItemGroupSortViewModelModule (copy), ReactModule (copy), CatalogItemGroupSortViewModule (copy)
	local Copy = table.clone((UseCatalogItemGroupSortViewModelModule(p1)))
	Copy.ref = Ref
	
	return ReactModule.createElement(CatalogItemGroupSortViewModule, Copy)
end)