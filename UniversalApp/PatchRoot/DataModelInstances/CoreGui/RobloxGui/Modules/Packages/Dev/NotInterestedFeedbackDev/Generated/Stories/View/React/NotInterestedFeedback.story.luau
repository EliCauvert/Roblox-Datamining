local NotInterestedFeedbackDev = script:FindFirstAncestor("NotInterestedFeedbackDev")
local Parent = NotInterestedFeedbackDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local NotInterestedFeedbackViewModule = require(Parent.NotInterestedFeedback.View.React.NotInterestedFeedbackView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "NotInterestedFeedback",
	summary = "NotInterestedFeedback in each state its Variants file names.",
	sample = require(NotInterestedFeedbackDev.NotInterestedFeedbackSample),
	variants = require(NotInterestedFeedbackDev.Stories.NotInterestedFeedbackVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), NotInterestedFeedbackViewModule (copy)
		return TypedReactModule.createElement(NotInterestedFeedbackViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}