-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local IconButton = FoundationModule.IconButton
local UseTextAlignmentButtonStateModule = require(MomentsCreation.Components.TextOverlay.useTextAlignmentButtonState)
local _ = require(MomentsCreation.Types.CreationFlowTypes)

return function(Frame)
	-- upvalues: UseTextAlignmentButtonStateModule (copy), ReactModule (copy), IconButton (copy), FoundationModule (copy)
	local UseTextAlignmentButtonStateModuleResult = UseTextAlignmentButtonStateModule(Frame.controller)
	
	return ReactModule.createElement(IconButton, {
		LayoutOrder = Frame.LayoutOrder,
		icon = UseTextAlignmentButtonStateModuleResult.icon,
		onActivated = UseTextAlignmentButtonStateModuleResult.onActivated,
		size = FoundationModule.Enums.InputSize.Medium
	})
end