local DiscoverySduiDev = script:FindFirstAncestor("DiscoverySduiDev")
local Parent = DiscoverySduiDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local AgeCheckUpsellRowModule = require(Parent.DiscoverySdui.Components.AgeCheckUpsellRow)
local AgeCheckUpsellRowSampleModule = require(DiscoverySduiDev.AgeCheckUpsellRowSample)
local AgeCheckUpsellRowVariantsModule = require(DiscoverySduiDev.Stories.AgeCheckUpsellRowVariants)
local ReactResult = AgeCheckUpsellRowModule.react()
local AgeCheckUpsellRow = ComponentStoryModule({
	name = "AgeCheckUpsellRow",
	summary = "AgeCheckUpsellRow in each state its Variants file names.",
	sample = AgeCheckUpsellRowSampleModule,
	variants = AgeCheckUpsellRowVariantsModule
})

return {
	name = AgeCheckUpsellRow.name,
	summary = AgeCheckUpsellRow.summary,
	roact = TypedReactModule,
	controls = AgeCheckUpsellRow.controls,
	story = function(p1)
		-- upvalues: AgeCheckUpsellRow (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = AgeCheckUpsellRow.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}