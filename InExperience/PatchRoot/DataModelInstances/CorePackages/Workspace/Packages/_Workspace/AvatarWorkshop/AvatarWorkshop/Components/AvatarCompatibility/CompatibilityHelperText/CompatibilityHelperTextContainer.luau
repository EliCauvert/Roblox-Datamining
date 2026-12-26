-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarWorkshop").Parent.React)
local CompatibilityHelperTextViewModule = require(script.Parent.CompatibilityHelperTextView)
local UseCompatibilityHelperTextViewModelModule = require(script.Parent.useCompatibilityHelperTextViewModel)

return function(Frame)
	-- upvalues: UseCompatibilityHelperTextViewModelModule (copy), ReactModule (copy), CompatibilityHelperTextViewModule (copy)
	local UseCompatibilityHelperTextViewModelModuleResult = UseCompatibilityHelperTextViewModelModule(Frame.currentRigType)
	
	if UseCompatibilityHelperTextViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(CompatibilityHelperTextViewModule, {
			message = UseCompatibilityHelperTextViewModelModuleResult.message,
			onViewDetails = UseCompatibilityHelperTextViewModelModuleResult.onViewDetails,
			LayoutOrder = Frame.LayoutOrder
		})
	end
end