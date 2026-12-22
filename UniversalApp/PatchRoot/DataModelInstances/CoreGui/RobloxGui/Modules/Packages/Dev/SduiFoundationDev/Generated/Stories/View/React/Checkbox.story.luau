local SduiFoundationDev = script:FindFirstAncestor("SduiFoundationDev")
local Parent = SduiFoundationDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local CheckboxModule = require(Parent.SduiFoundation.Components.Checkbox)
local CheckboxSampleModule = require(SduiFoundationDev.CheckboxSample)
local CheckboxVariantsModule = require(SduiFoundationDev.Stories.CheckboxVariants)
local ReactResult = CheckboxModule.react()
local Checkbox = ComponentStoryModule({
	name = "Checkbox",
	summary = "Checkbox in each state its Variants file names.",
	sample = CheckboxSampleModule,
	variants = CheckboxVariantsModule
})

return {
	name = Checkbox.name,
	summary = Checkbox.summary,
	roact = TypedReactModule,
	controls = Checkbox.controls,
	story = function(p1)
		-- upvalues: Checkbox (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = Checkbox.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}