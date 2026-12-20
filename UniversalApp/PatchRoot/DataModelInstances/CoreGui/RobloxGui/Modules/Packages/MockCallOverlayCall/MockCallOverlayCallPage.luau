local MockCallOverlayCall = script:FindFirstAncestor("MockCallOverlayCall")
local Parent = MockCallOverlayCall.Parent

return require(Parent.PageRuntime.routePage)(require(MockCallOverlayCall.Generated.MockCallOverlayCallDefinition), {
	viewModel = require(MockCallOverlayCall.MockCallOverlayCallViewModel),
	view = {
		react = function()
			-- upvalues: MockCallOverlayCall (copy)
			return require(MockCallOverlayCall.View.React.MockCallOverlayCallView)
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