local TextFeedbackFormDev = script:FindFirstAncestor("TextFeedbackFormDev")
local Parent = TextFeedbackFormDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local TextFeedbackFormViewModule = require(Parent.TextFeedbackForm.View.React.TextFeedbackFormView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "TextFeedbackForm",
	summary = "TextFeedbackForm in each state its Variants file names.",
	sample = require(TextFeedbackFormDev.TextFeedbackFormSample),
	variants = require(TextFeedbackFormDev.Stories.TextFeedbackFormVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), TextFeedbackFormViewModule (copy)
		return TypedReactModule.createElement(TextFeedbackFormViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}