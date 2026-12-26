-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("Gifting").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local IconButton = FoundationModule.IconButton
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize

return ReactModule.memo(function(Frame)
	-- upvalues: ReactModule (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy)
	return ReactModule.createElement(IconButton, {
		testId = "gift-icon-button",
		icon = IconName.GiftBox,
		onActivated = Frame.onActivated,
		isCircular = Frame.isCircular == true,
		isDisabled = Frame.isDisabled,
		LayoutOrder = Frame.LayoutOrder,
		size = InputSize.Medium,
		variant = ButtonVariant.Standard
	})
end)