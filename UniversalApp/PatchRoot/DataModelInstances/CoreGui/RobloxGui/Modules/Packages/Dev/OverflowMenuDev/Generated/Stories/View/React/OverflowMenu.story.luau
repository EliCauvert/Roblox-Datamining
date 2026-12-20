local OverflowMenuDev = script:FindFirstAncestor("OverflowMenuDev")
local Parent = OverflowMenuDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local OverflowMenuModule = require(Parent.OverflowMenu.Components.OverflowMenu)
local OverflowMenuSampleModule = require(OverflowMenuDev.OverflowMenuSample)
local OverflowMenuVariantsModule = require(OverflowMenuDev.Stories.OverflowMenuVariants)
local ReactResult = OverflowMenuModule.react()
local OverflowMenu = ComponentStoryModule({
	name = "OverflowMenu",
	summary = "OverflowMenu in each state its Variants file names.",
	sample = OverflowMenuSampleModule,
	variants = OverflowMenuVariantsModule
})

return {
	name = OverflowMenu.name,
	summary = OverflowMenu.summary,
	roact = TypedReactModule,
	controls = OverflowMenu.controls,
	story = function(p1)
		-- upvalues: OverflowMenu (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = OverflowMenu.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}