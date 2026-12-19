local DiscoverySduiDev = script:FindFirstAncestor("DiscoverySduiDev")
local Parent = DiscoverySduiDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local AssociatedItemsRowModule = require(Parent.DiscoverySdui.Components.AssociatedItemsRow)
local AssociatedItemsRowSampleModule = require(DiscoverySduiDev.AssociatedItemsRowSample)
local AssociatedItemsRowVariantsModule = require(DiscoverySduiDev.Stories.AssociatedItemsRowVariants)
local ReactResult = AssociatedItemsRowModule.react()
local AssociatedItemsRow = ComponentStoryModule({
	name = "AssociatedItemsRow",
	summary = "AssociatedItemsRow in each state its Variants file names.",
	sample = AssociatedItemsRowSampleModule,
	variants = AssociatedItemsRowVariantsModule
})

return {
	name = AssociatedItemsRow.name,
	summary = AssociatedItemsRow.summary,
	roact = TypedReactModule,
	controls = AssociatedItemsRow.controls,
	story = function(p1)
		-- upvalues: AssociatedItemsRow (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = AssociatedItemsRow.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}