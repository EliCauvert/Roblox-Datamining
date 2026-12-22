local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.OptionSelectorCollection
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local PlaceholderWrapperSampleModule = require(Parent.Dev.SduiSharedContentDev.PlaceholderWrapperSample)
local SduiVariableItemWidthCarouselSampleModule = require(script.Parent.SduiVariableItemWidthCarouselSample)

return function()
	-- upvalues: ConstantGetterModule (copy), SduiVariableItemWidthCarouselSampleModule (copy), PlaceholderWrapperSampleModule (copy)
	return {
		layoutOrder = ConstantGetterModule(nil),
		paddingBetweenOptionSelectorAndCollection = ConstantGetterModule(12),
		title = ConstantGetterModule(nil),
		optionRow = ConstantGetterModule(SduiVariableItemWidthCarouselSampleModule()),
		placeholderWrapper = ConstantGetterModule(PlaceholderWrapperSampleModule()),
		getCollection = ConstantGetterModule(nil)
	}
end