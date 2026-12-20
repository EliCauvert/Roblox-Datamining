local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.SduiCollectionGrid
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local CollectionGridRecordsSampleModule = require(Parent.Dev.CollectionViewsDev.CollectionGridRecordsSample)

return function()
	-- upvalues: ConstantGetterModule (copy), CollectionGridRecordsSampleModule (copy)
	return {
		children = ConstantGetterModule(nil),
		rows = ConstantGetterModule(nil),
		revealMoreButton = ConstantGetterModule(nil),
		focusNavActions = ConstantGetterModule(nil),
		containerFrame = ConstantGetterModule(nil),
		grid = ConstantGetterModule(CollectionGridRecordsSampleModule())
	}
end