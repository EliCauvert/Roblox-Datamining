local Parent = script:FindFirstAncestor("SduiCollectionsDev").Parent.Parent
local _ = Parent.SduiCollections.Components.SduiCollectionCarousel
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local CollectionCarouselRecordsSampleModule = require(Parent.Dev.CollectionViewsDev.CollectionCarouselRecordsSample)

return function()
	-- upvalues: ConstantGetterModule (copy), CollectionCarouselRecordsSampleModule (copy)
	return {
		estimatedListHeight = ConstantGetterModule(nil),
		nodes = ConstantGetterModule({}),
		impressionStamp = ConstantGetterModule(nil),
		carousel = ConstantGetterModule(CollectionCarouselRecordsSampleModule()),
		children = ConstantGetterModule(nil),
		header = ConstantGetterModule(nil),
		focusNavActions = ConstantGetterModule(nil),
		containerFrame = ConstantGetterModule(nil),
		scrollingFrameRef = ConstantGetterModule({ current = nil }),
		sendScrollEvent = ConstantGetterModule(function() end),
		onScrollStart = function() end,
		onScrollSettled = function() end
	}
end