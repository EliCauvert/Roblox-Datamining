local SduiVerticalFeedDev = script:FindFirstAncestor("SduiVerticalFeedDev")
local Parent = SduiVerticalFeedDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FeedImpressionsModule = require(Parent.SduiVerticalFeed.Components.FeedImpressions)
local FeedImpressionsSampleModule = require(SduiVerticalFeedDev.FeedImpressionsSample)
local FeedImpressionsVariantsModule = require(SduiVerticalFeedDev.Stories.FeedImpressionsVariants)
local ReactResult = FeedImpressionsModule.react()
local FeedImpressions = ComponentStoryModule({
	name = "FeedImpressions",
	summary = "FeedImpressions in each state its Variants file names.",
	sample = FeedImpressionsSampleModule,
	variants = FeedImpressionsVariantsModule
})

return {
	name = FeedImpressions.name,
	summary = FeedImpressions.summary,
	roact = TypedReactModule,
	controls = FeedImpressions.controls,
	story = function(p1)
		-- upvalues: FeedImpressions (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FeedImpressions.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}