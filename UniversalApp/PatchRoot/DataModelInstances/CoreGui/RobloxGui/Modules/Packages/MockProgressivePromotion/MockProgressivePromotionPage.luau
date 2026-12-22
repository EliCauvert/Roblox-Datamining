local MockProgressivePromotion = script:FindFirstAncestor("MockProgressivePromotion")
local Parent = MockProgressivePromotion.Parent

return require(Parent.PageRuntime.routePage)(require(MockProgressivePromotion.Generated.MockProgressivePromotionDefinition), {
	viewModel = require(MockProgressivePromotion.MockProgressivePromotionViewModel),
	view = {
		react = function()
			-- upvalues: MockProgressivePromotion (copy)
			return require(MockProgressivePromotion.View.React.MockProgressivePromotionView)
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