local NotInterestedFeedback = script:FindFirstAncestor("NotInterestedFeedback")
local Parent = NotInterestedFeedback.Parent

return require(Parent.PageRuntime.routePage)(require(NotInterestedFeedback.Generated.NotInterestedFeedbackDefinition), {
	viewModel = require(NotInterestedFeedback.NotInterestedFeedbackViewModel),
	view = {
		react = function()
			-- upvalues: NotInterestedFeedback (copy)
			return require(NotInterestedFeedback.View.React.NotInterestedFeedbackView)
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