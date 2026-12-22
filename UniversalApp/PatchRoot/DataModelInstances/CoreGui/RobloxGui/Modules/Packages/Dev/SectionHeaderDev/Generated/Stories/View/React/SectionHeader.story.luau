local SectionHeaderDev = script:FindFirstAncestor("SectionHeaderDev")
local Parent = SectionHeaderDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SectionHeaderModule = require(Parent.SectionHeader.Components.SectionHeader)
local SectionHeaderSampleModule = require(SectionHeaderDev.SectionHeaderSample)
local SectionHeaderVariantsModule = require(SectionHeaderDev.Stories.SectionHeaderVariants)
local ReactResult = SectionHeaderModule.react()
local SectionHeader = ComponentStoryModule({
	name = "SectionHeader",
	summary = "SectionHeader in each state its Variants file names.",
	sample = SectionHeaderSampleModule,
	variants = SectionHeaderVariantsModule
})

return {
	name = SectionHeader.name,
	summary = SectionHeader.summary,
	roact = TypedReactModule,
	controls = SectionHeader.controls,
	story = function(p1)
		-- upvalues: SectionHeader (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SectionHeader.apply(if p1 then p1.controls else nil).viewModel,
			title = TypedReactModule.createElement("Frame"),
			subtitle = TypedReactModule.createElement("Frame"),
			icon = TypedReactModule.createElement("Frame"),
			right = TypedReactModule.createElement("Frame")
		})
	end
}