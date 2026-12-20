local SearchHeaderWidgetDev = script:FindFirstAncestor("SearchHeaderWidgetDev")
local Parent = SearchHeaderWidgetDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SearchHeaderWidgetModule = require(Parent.SearchHeaderWidget.Components.SearchHeaderWidget)
local SearchHeaderWidgetSampleModule = require(SearchHeaderWidgetDev.SearchHeaderWidgetSample)
local SearchHeaderWidgetVariantsModule = require(SearchHeaderWidgetDev.Stories.SearchHeaderWidgetVariants)
local ReactResult = SearchHeaderWidgetModule.react()
local SearchHeaderWidget = ComponentStoryModule({
	name = "SearchHeaderWidget",
	summary = "SearchHeaderWidget in each state its Variants file names.",
	sample = SearchHeaderWidgetSampleModule,
	variants = SearchHeaderWidgetVariantsModule
})

return {
	name = SearchHeaderWidget.name,
	summary = SearchHeaderWidget.summary,
	roact = TypedReactModule,
	controls = SearchHeaderWidget.controls,
	story = function(p1)
		-- upvalues: SearchHeaderWidget (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SearchHeaderWidget.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}