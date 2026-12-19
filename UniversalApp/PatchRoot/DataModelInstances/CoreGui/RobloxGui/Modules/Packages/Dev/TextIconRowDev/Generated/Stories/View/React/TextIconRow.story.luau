local TextIconRowDev = script:FindFirstAncestor("TextIconRowDev")
local Parent = TextIconRowDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local TextIconRowModule = require(Parent.TextIconRow.Components.TextIconRow)
local TextIconRowSampleModule = require(TextIconRowDev.TextIconRowSample)
local TextIconRowVariantsModule = require(TextIconRowDev.Stories.TextIconRowVariants)
local ReactResult = TextIconRowModule.react()
local TextIconRow = ComponentStoryModule({
	name = "TextIconRow",
	summary = "TextIconRow in each state its Variants file names.",
	sample = TextIconRowSampleModule,
	variants = TextIconRowVariantsModule
})

return {
	name = TextIconRow.name,
	summary = TextIconRow.summary,
	roact = TypedReactModule,
	controls = TextIconRow.controls,
	story = function(p1)
		-- upvalues: TextIconRow (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, TextIconRow.apply(if p1 then p1.controls else nil).viewModel)
	end
}