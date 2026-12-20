local SduiVerticalFeedDev = script:FindFirstAncestor("SduiVerticalFeedDev")
local Parent = SduiVerticalFeedDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local VerticalFeedModule = require(Parent.SduiVerticalFeed.Components.VerticalFeed)
local VerticalFeedSampleModule = require(SduiVerticalFeedDev.VerticalFeedSample)
local VerticalFeedVariantsModule = require(SduiVerticalFeedDev.Stories.VerticalFeedVariants)
local ReactResult = VerticalFeedModule.react()
local VerticalFeed = ComponentStoryModule({
	name = "VerticalFeed",
	summary = "VerticalFeed in each state its Variants file names.",
	sample = VerticalFeedSampleModule,
	variants = VerticalFeedVariantsModule
})

return {
	name = VerticalFeed.name,
	summary = VerticalFeed.summary,
	roact = TypedReactModule,
	controls = VerticalFeed.controls,
	story = function(p1)
		-- upvalues: VerticalFeed (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = VerticalFeed.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}