local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local CatalogModule = require(Parent.RoseChrome.catalog)
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy), CatalogModule (copy)
	return {
		headerActions = nil,
		experience = ConstantGetterModule(CatalogModule.experience),
		controls = ConstantGetterModule(CatalogModule.controls),
		rows = ConstantGetterModule(CatalogModule.rows),
		footer = ConstantGetterModule(CatalogModule.footer),
		onActivate = function(_) end
	}
end