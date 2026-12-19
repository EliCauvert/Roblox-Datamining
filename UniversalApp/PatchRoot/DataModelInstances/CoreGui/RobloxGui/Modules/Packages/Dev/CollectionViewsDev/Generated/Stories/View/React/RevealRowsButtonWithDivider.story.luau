local CollectionViewsDev = script:FindFirstAncestor("CollectionViewsDev")
local Parent = CollectionViewsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local RevealRowsButtonWithDividerModule = require(Parent.CollectionViews.Components.RevealRowsButtonWithDivider)
local RevealRowsButtonWithDividerSampleModule = require(CollectionViewsDev.RevealRowsButtonWithDividerSample)
local RevealRowsButtonWithDividerVariantsModule = require(CollectionViewsDev.Stories.RevealRowsButtonWithDividerVariants)
local ReactResult = RevealRowsButtonWithDividerModule.react()
local RevealRowsButtonWithDivider = ComponentStoryModule({
	name = "RevealRowsButtonWithDivider",
	summary = "RevealRowsButtonWithDivider in each state its Variants file names.",
	sample = RevealRowsButtonWithDividerSampleModule,
	variants = RevealRowsButtonWithDividerVariantsModule
})

return {
	name = RevealRowsButtonWithDivider.name,
	summary = RevealRowsButtonWithDivider.summary,
	roact = TypedReactModule,
	controls = RevealRowsButtonWithDivider.controls,
	story = function(p1)
		-- upvalues: RevealRowsButtonWithDivider (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, RevealRowsButtonWithDivider.apply(if p1 then p1.controls else nil).viewModel)
	end
}