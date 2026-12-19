local FoundationChromeDev = script:FindFirstAncestor("FoundationChromeDev")
local Parent = FoundationChromeDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local NavigationRailModule = require(Parent.FoundationChrome.Components.NavigationRail)
local NavigationRailSampleModule = require(FoundationChromeDev.NavigationRailSample)
local NavigationRailVariantsModule = require(FoundationChromeDev.Stories.NavigationRailVariants)
local ReactResult = NavigationRailModule.react()
local NavigationRail = ComponentStoryModule({
	name = "NavigationRail",
	summary = "NavigationRail in each state its Variants file names.",
	sample = NavigationRailSampleModule,
	variants = NavigationRailVariantsModule
})

return {
	name = NavigationRail.name,
	summary = NavigationRail.summary,
	roact = TypedReactModule,
	controls = NavigationRail.controls,
	story = function(p1)
		-- upvalues: NavigationRail (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = NavigationRail.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}