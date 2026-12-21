local SearchIconButtonDev = script:FindFirstAncestor("SearchIconButtonDev")
local Parent = SearchIconButtonDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SearchIconButtonModule = require(Parent.SearchIconButton.Components.SearchIconButton)
local SearchIconButtonSampleModule = require(SearchIconButtonDev.SearchIconButtonSample)
local SearchIconButtonVariantsModule = require(SearchIconButtonDev.Stories.SearchIconButtonVariants)
local ReactResult = SearchIconButtonModule.react()
local SearchIconButton = ComponentStoryModule({
	name = "SearchIconButton",
	summary = "SearchIconButton in each state its Variants file names.",
	sample = SearchIconButtonSampleModule,
	variants = SearchIconButtonVariantsModule
})

return {
	name = SearchIconButton.name,
	summary = SearchIconButton.summary,
	roact = TypedReactModule,
	controls = SearchIconButton.controls,
	story = function(p1)
		-- upvalues: SearchIconButton (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, SearchIconButton.apply(if p1 then p1.controls else nil).viewModel)
	end
}