local MockCallOverlay = script:FindFirstAncestor("MockCallOverlay")
local Parent = MockCallOverlay.Parent

return require(Parent.PageRuntime.routePage)(require(MockCallOverlay.Generated.MockCallOverlayDefinition), {
	viewModel = require(MockCallOverlay.MockCallOverlayViewModel),
	view = {
		react = function()
			-- upvalues: MockCallOverlay (copy)
			return require(MockCallOverlay.View.React.MockCallOverlayView)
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