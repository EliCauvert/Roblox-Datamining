local Components = script:FindFirstAncestor("Components")
local AgeCheckUpsellRow = Components.AgeCheckUpsellRow

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "AgeCheckUpsellRow" }, {
	viewModel = require(AgeCheckUpsellRow.AgeCheckUpsellRowViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: AgeCheckUpsellRow (copy)
			return require(AgeCheckUpsellRow.View.React.AgeCheckUpsellRowView)
		end
	}
})