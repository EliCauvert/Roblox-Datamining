local FoundationChromeDev = script:FindFirstAncestor("FoundationChromeDev")
local Parent = FoundationChromeDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local NavigationBarModule = require(Parent.FoundationChrome.Components.NavigationBar)
local NavigationBarSampleModule = require(FoundationChromeDev.NavigationBarSample)
local NavigationBarVariantsModule = require(FoundationChromeDev.Stories.NavigationBarVariants)
local ReactResult = NavigationBarModule.react()
local NavigationBar = ComponentStoryModule({
	name = "NavigationBar",
	summary = "NavigationBar in each state its Variants file names.",
	sample = NavigationBarSampleModule,
	variants = NavigationBarVariantsModule
})

return {
	name = NavigationBar.name,
	summary = NavigationBar.summary,
	roact = TypedReactModule,
	controls = NavigationBar.controls,
	story = function(p1)
		-- upvalues: NavigationBar (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = NavigationBar.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}