local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.SduiVariableItemWidthCarousel
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local VariableItemWidthCarouselRecordsSampleModule = require(Parent.Dev.CollectionViewsDev.VariableItemWidthCarouselRecordsSample)

return function()
	-- upvalues: ConstantGetterModule (copy), VariableItemWidthCarouselRecordsSampleModule (copy)
	return {
		nodeOf = ConstantGetterModule(function(_)
			return nil
		end),
		impressionStamp = ConstantGetterModule(nil),
		carousel = ConstantGetterModule(VariableItemWidthCarouselRecordsSampleModule()),
		header = ConstantGetterModule(nil),
		itemHeight = ConstantGetterModule(48),
		scrollingFrameRef = ConstantGetterModule({ current = nil }),
		sendScrollEvent = ConstantGetterModule(function() end)
	}
end