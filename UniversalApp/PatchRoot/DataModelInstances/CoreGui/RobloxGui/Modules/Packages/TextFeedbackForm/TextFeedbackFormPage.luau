local TextFeedbackForm = script:FindFirstAncestor("TextFeedbackForm")
local Parent = TextFeedbackForm.Parent

return require(Parent.PageRuntime.routePage)(require(TextFeedbackForm.Generated.TextFeedbackFormDefinition), {
	viewModel = require(TextFeedbackForm.TextFeedbackFormViewModel),
	view = {
		react = function()
			-- upvalues: TextFeedbackForm (copy)
			return require(TextFeedbackForm.View.React.TextFeedbackFormView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})