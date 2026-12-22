local NotificationsHeaderWidgetDev = script:FindFirstAncestor("NotificationsHeaderWidgetDev")
local Parent = NotificationsHeaderWidgetDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local NotificationsHeaderWidgetModule = require(Parent.NotificationsHeaderWidget.Components.NotificationsHeaderWidget)
local NotificationsHeaderWidgetSampleModule = require(NotificationsHeaderWidgetDev.NotificationsHeaderWidgetSample)
local NotificationsHeaderWidgetVariantsModule = require(NotificationsHeaderWidgetDev.Stories.NotificationsHeaderWidgetVariants)
local ReactResult = NotificationsHeaderWidgetModule.react()
local NotificationsHeaderWidget = ComponentStoryModule({
	name = "NotificationsHeaderWidget",
	summary = "NotificationsHeaderWidget in each state its Variants file names.",
	sample = NotificationsHeaderWidgetSampleModule,
	variants = NotificationsHeaderWidgetVariantsModule
})

return {
	name = NotificationsHeaderWidget.name,
	summary = NotificationsHeaderWidget.summary,
	roact = TypedReactModule,
	controls = NotificationsHeaderWidget.controls,
	story = function(p1)
		-- upvalues: NotificationsHeaderWidget (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = NotificationsHeaderWidget.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}