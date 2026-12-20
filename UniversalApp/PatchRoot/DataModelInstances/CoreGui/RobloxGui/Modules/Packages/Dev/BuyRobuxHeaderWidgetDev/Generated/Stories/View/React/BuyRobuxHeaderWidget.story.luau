local BuyRobuxHeaderWidgetDev = script:FindFirstAncestor("BuyRobuxHeaderWidgetDev")
local Parent = BuyRobuxHeaderWidgetDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local BuyRobuxHeaderWidgetModule = require(Parent.BuyRobuxHeaderWidget.Components.BuyRobuxHeaderWidget)
local BuyRobuxHeaderWidgetSampleModule = require(BuyRobuxHeaderWidgetDev.BuyRobuxHeaderWidgetSample)
local BuyRobuxHeaderWidgetVariantsModule = require(BuyRobuxHeaderWidgetDev.Stories.BuyRobuxHeaderWidgetVariants)
local ReactResult = BuyRobuxHeaderWidgetModule.react()
local BuyRobuxHeaderWidget = ComponentStoryModule({
	name = "BuyRobuxHeaderWidget",
	summary = "BuyRobuxHeaderWidget in each state its Variants file names.",
	sample = BuyRobuxHeaderWidgetSampleModule,
	variants = BuyRobuxHeaderWidgetVariantsModule
})

return {
	name = BuyRobuxHeaderWidget.name,
	summary = BuyRobuxHeaderWidget.summary,
	roact = TypedReactModule,
	controls = BuyRobuxHeaderWidget.controls,
	story = function(p1)
		-- upvalues: BuyRobuxHeaderWidget (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = BuyRobuxHeaderWidget.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}