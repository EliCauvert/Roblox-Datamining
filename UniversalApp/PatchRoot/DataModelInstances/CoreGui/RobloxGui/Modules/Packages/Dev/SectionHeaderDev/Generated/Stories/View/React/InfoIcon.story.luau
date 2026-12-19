local SectionHeaderDev = script:FindFirstAncestor("SectionHeaderDev")
local Parent = SectionHeaderDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local InfoIconModule = require(Parent.SectionHeader.Components.InfoIcon)
local InfoIconSampleModule = require(SectionHeaderDev.InfoIconSample)
local InfoIconVariantsModule = require(SectionHeaderDev.Stories.InfoIconVariants)
local ReactResult = InfoIconModule.react()
local InfoIcon = ComponentStoryModule({
	name = "InfoIcon",
	summary = "InfoIcon in each state its Variants file names.",
	sample = InfoIconSampleModule,
	variants = InfoIconVariantsModule
})

return {
	name = InfoIcon.name,
	summary = InfoIcon.summary,
	roact = TypedReactModule,
	controls = InfoIcon.controls,
	story = function(p1)
		-- upvalues: InfoIcon (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, InfoIcon.apply(if p1 then p1.controls else nil).viewModel)
	end
}