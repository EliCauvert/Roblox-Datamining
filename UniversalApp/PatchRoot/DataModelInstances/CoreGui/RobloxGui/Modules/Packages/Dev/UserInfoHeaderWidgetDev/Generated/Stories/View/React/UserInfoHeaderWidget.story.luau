local UserInfoHeaderWidgetDev = script:FindFirstAncestor("UserInfoHeaderWidgetDev")
local Parent = UserInfoHeaderWidgetDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local UserInfoHeaderWidgetModule = require(Parent.UserInfoHeaderWidget.Components.UserInfoHeaderWidget)
local UserInfoHeaderWidgetSampleModule = require(UserInfoHeaderWidgetDev.UserInfoHeaderWidgetSample)
local UserInfoHeaderWidgetVariantsModule = require(UserInfoHeaderWidgetDev.Stories.UserInfoHeaderWidgetVariants)
local ReactResult = UserInfoHeaderWidgetModule.react()
local UserInfoHeaderWidget = ComponentStoryModule({
	name = "UserInfoHeaderWidget",
	summary = "UserInfoHeaderWidget in each state its Variants file names.",
	sample = UserInfoHeaderWidgetSampleModule,
	variants = UserInfoHeaderWidgetVariantsModule
})

return {
	name = UserInfoHeaderWidget.name,
	summary = UserInfoHeaderWidget.summary,
	roact = TypedReactModule,
	controls = UserInfoHeaderWidget.controls,
	story = function(p1)
		-- upvalues: UserInfoHeaderWidget (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = UserInfoHeaderWidget.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}