local Components = script:FindFirstAncestor("Components")
local PopForcePicker = Components.PopForcePicker

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "PopForcePicker" }, {
	viewModel = require(PopForcePicker.ViewModel.PopForcePickerViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: PopForcePicker (copy)
			return require(PopForcePicker.View.React.PopForcePickerView)
		end
	}
})