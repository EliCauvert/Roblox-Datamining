local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.FilterPillsCarousel
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local FilterPillCarouselSampleModule = require(Parent.Dev.GameFiltersDev.FilterPillCarouselSample)

return function()
	-- upvalues: ConstantGetterModule (copy), FilterPillCarouselSampleModule (copy)
	return {
		hasFilters = ConstantGetterModule(true),
		tag = ConstantGetterModule("filters"),
		backgroundStyle = ConstantGetterModule(nil),
		title = ConstantGetterModule("Filters"),
		carousel = ConstantGetterModule(FilterPillCarouselSampleModule()),
		estimatedListHeight = ConstantGetterModule(48)
	}
end