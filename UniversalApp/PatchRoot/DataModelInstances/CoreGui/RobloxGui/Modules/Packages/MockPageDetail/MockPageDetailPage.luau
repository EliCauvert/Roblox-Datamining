local MockPageDetail = script:FindFirstAncestor("MockPageDetail")
local Parent = MockPageDetail.Parent
local config = {
	viewModel = require(MockPageDetail.MockPageDetailViewModel),
	view = {
		react = function()
			-- upvalues: MockPageDetail (copy)
			return require(MockPageDetail.View.React.MockPageDetailView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
}
local _ = config.viewModel

return require(Parent.PageRuntime.routePage)(require(MockPageDetail.Generated.MockPageDetailDefinition), config)