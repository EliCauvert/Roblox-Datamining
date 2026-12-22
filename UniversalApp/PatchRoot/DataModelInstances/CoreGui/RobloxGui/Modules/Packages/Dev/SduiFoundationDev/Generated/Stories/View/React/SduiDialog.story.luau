local SduiFoundationDev = script:FindFirstAncestor("SduiFoundationDev")
local Parent = SduiFoundationDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SduiDialogModule = require(Parent.SduiFoundation.Components.SduiDialog)
local SduiDialogSampleModule = require(SduiFoundationDev.SduiDialogSample)
local SduiDialogVariantsModule = require(SduiFoundationDev.Stories.SduiDialogVariants)
local ReactResult = SduiDialogModule.react()
local SduiDialog = ComponentStoryModule({
	name = "SduiDialog",
	summary = "SduiDialog in each state its Variants file names.",
	sample = SduiDialogSampleModule,
	variants = SduiDialogVariantsModule
})

return {
	name = SduiDialog.name,
	summary = SduiDialog.summary,
	roact = TypedReactModule,
	controls = SduiDialog.controls,
	story = function(p1)
		-- upvalues: SduiDialog (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SduiDialog.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}