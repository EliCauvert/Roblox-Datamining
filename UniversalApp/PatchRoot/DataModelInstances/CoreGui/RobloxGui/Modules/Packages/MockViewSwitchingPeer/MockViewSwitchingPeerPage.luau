local MockViewSwitchingPeer = script:FindFirstAncestor("MockViewSwitchingPeer")
local Parent = MockViewSwitchingPeer.Parent

return require(Parent.PageRuntime.routePage)(require(MockViewSwitchingPeer.Generated.MockViewSwitchingPeerDefinition), {
	viewModel = require(MockViewSwitchingPeer.MockViewSwitchingPeerViewModel),
	view = {
		react = function()
			-- upvalues: MockViewSwitchingPeer (copy)
			return require(MockViewSwitchingPeer.View.React.MockViewSwitchingPeerView)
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