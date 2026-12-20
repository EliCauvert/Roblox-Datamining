local GamePlayButtonDev = script:FindFirstAncestor("GamePlayButtonDev")
local Parent = GamePlayButtonDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local PopForcePickerModule = require(Parent.GamePlayButton.Components.PopForcePicker)
local PopForcePickerSampleModule = require(GamePlayButtonDev.PopForcePickerSample)
local PopForcePickerVariantsModule = require(GamePlayButtonDev.Stories.PopForcePickerVariants)
local ReactResult = PopForcePickerModule.react()
local PopForcePicker = ComponentStoryModule({
	name = "PopForcePicker",
	summary = "PopForcePicker in each state its Variants file names.",
	sample = PopForcePickerSampleModule,
	variants = PopForcePickerVariantsModule
})

return {
	name = PopForcePicker.name,
	summary = PopForcePicker.summary,
	roact = TypedReactModule,
	controls = PopForcePicker.controls,
	story = function(p1)
		-- upvalues: PopForcePicker (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = PopForcePicker.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}