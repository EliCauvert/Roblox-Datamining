local Components = script:FindFirstAncestor("Components")
local SectionHeader = Components.SectionHeader

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SectionHeader" }, {
	viewModel = require(SectionHeader.SectionHeaderViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SectionHeader (copy)
			return require(SectionHeader.View.React.SectionHeaderView)
		end
	}
})