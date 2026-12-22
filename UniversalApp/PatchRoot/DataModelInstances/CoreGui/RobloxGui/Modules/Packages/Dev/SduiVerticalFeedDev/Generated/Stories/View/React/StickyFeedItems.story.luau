local SduiVerticalFeedDev = script:FindFirstAncestor("SduiVerticalFeedDev")
local Parent = SduiVerticalFeedDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local StickyFeedItemsModule = require(Parent.SduiVerticalFeed.Components.StickyFeedItems)
local StickyFeedItemsSampleModule = require(SduiVerticalFeedDev.StickyFeedItemsSample)
local StickyFeedItemsVariantsModule = require(SduiVerticalFeedDev.Stories.StickyFeedItemsVariants)
local ReactResult = StickyFeedItemsModule.react()
local StickyFeedItems = ComponentStoryModule({
	name = "StickyFeedItems",
	summary = "StickyFeedItems in each state its Variants file names.",
	sample = StickyFeedItemsSampleModule,
	variants = StickyFeedItemsVariantsModule
})

return {
	name = StickyFeedItems.name,
	summary = StickyFeedItems.summary,
	roact = TypedReactModule,
	controls = StickyFeedItems.controls,
	story = function(p1)
		-- upvalues: StickyFeedItems (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = StickyFeedItems.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}