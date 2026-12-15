local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local CompatibilityHelperTextViewModule = require(script.Parent.CompatibilityHelperTextView)
local UseCompatibilityHelperTextViewModelModule = require(script.Parent.useCompatibilityHelperTextViewModel)

return function(Frame)
	-- upvalues: UseCompatibilityHelperTextViewModelModule (copy), ReactModule (copy), CompatibilityHelperTextViewModule (copy)
	local UseCompatibilityHelperTextViewModelModuleResult = UseCompatibilityHelperTextViewModelModule(Frame.currentRigType)
	
	return if UseCompatibilityHelperTextViewModelModuleResult == nil then nil else ReactModule.createElement(CompatibilityHelperTextViewModule, {
		message = UseCompatibilityHelperTextViewModelModuleResult.message,
		onViewDetails = UseCompatibilityHelperTextViewModelModuleResult.onViewDetails,
		LayoutOrder = Frame.LayoutOrder
	})
end