local ViewSwitcherDev = script:FindFirstAncestor("ViewSwitcherDev")
local Parent = ViewSwitcherDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local ViewSwitcherModule = require(Parent.ViewSwitcher.Components.ViewSwitcher)
local ViewSwitcherSampleModule = require(ViewSwitcherDev.ViewSwitcherSample)
local ViewSwitcherVariantsModule = require(ViewSwitcherDev.Stories.ViewSwitcherVariants)
local ReactResult = ViewSwitcherModule.react()
local ViewSwitcher = ComponentStoryModule({
	name = "ViewSwitcher",
	summary = "ViewSwitcher in each state its Variants file names.",
	sample = ViewSwitcherSampleModule,
	variants = ViewSwitcherVariantsModule
})

return {
	name = ViewSwitcher.name,
	summary = ViewSwitcher.summary,
	roact = TypedReactModule,
	controls = ViewSwitcher.controls,
	story = function(p1)
		-- upvalues: ViewSwitcher (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = ViewSwitcher.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}