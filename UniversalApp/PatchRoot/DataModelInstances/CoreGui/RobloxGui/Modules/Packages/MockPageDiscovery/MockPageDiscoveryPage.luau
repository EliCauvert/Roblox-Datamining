local MockPageDiscovery = script:FindFirstAncestor("MockPageDiscovery")
local Parent = MockPageDiscovery.Parent

return require(Parent.PageRuntime.routePage)(require(MockPageDiscovery.Generated.MockPageDiscoveryDefinition), {
	viewModel = require(MockPageDiscovery.MockPageDiscoveryViewModel),
	view = {
		react = function()
			-- upvalues: MockPageDiscovery (copy)
			return require(MockPageDiscovery.View.React.MockPageDiscoveryView)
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