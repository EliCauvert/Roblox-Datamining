local Components = script:FindFirstAncestor("Components")
local Checkbox = Components.Checkbox

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "Checkbox" }, {
	viewModel = require(Checkbox.CheckboxViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: Checkbox (copy)
			return require(Checkbox.View.React.CheckboxView)
		end
	}
})