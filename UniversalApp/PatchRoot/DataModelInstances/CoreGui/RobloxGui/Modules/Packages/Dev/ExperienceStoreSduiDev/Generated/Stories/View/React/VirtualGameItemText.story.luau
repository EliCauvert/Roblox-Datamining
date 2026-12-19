local ExperienceStoreSduiDev = script:FindFirstAncestor("ExperienceStoreSduiDev")
local Parent = ExperienceStoreSduiDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local VirtualGameItemTextModule = require(Parent.ExperienceStoreSdui.Components.VirtualGameItemText)
local VirtualGameItemTextSampleModule = require(ExperienceStoreSduiDev.VirtualGameItemTextSample)
local VirtualGameItemTextVariantsModule = require(ExperienceStoreSduiDev.Stories.VirtualGameItemTextVariants)
local ReactResult = VirtualGameItemTextModule.react()
local VirtualGameItemText = ComponentStoryModule({
	name = "VirtualGameItemText",
	summary = "VirtualGameItemText in each state its Variants file names.",
	sample = VirtualGameItemTextSampleModule,
	variants = VirtualGameItemTextVariantsModule
})

return {
	name = VirtualGameItemText.name,
	summary = VirtualGameItemText.summary,
	roact = TypedReactModule,
	controls = VirtualGameItemText.controls,
	story = function(p1)
		-- upvalues: VirtualGameItemText (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = VirtualGameItemText.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}