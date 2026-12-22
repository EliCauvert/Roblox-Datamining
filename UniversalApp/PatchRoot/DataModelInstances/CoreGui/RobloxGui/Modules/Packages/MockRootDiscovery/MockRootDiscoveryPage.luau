local MockRootDiscovery = script:FindFirstAncestor("MockRootDiscovery")
local Parent = MockRootDiscovery.Parent

return require(Parent.PageRuntime.routePage)(require(MockRootDiscovery.Generated.MockRootDiscoveryDefinition), {
	viewModel = require(MockRootDiscovery.MockRootDiscoveryViewModel),
	view = {
		react = function()
			-- upvalues: MockRootDiscovery (copy)
			return require(MockRootDiscovery.View.React.MockRootDiscoveryView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = require(MockRootDiscovery.MockRootDiscoveryPageExtensions)
})