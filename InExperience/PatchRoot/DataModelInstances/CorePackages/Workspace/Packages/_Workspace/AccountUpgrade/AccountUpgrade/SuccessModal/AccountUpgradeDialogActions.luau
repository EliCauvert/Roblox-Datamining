-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ButtonGroup = FoundationModule.ButtonGroup
local _ = FoundationModule.Enums.ButtonVariant
local Orientation = FoundationModule.Enums.Orientation

return function(Frame)
	-- upvalues: ReactModule (copy), ButtonGroup (copy), Orientation (copy)
	local Buttons = {}
	
	for _, Button in Frame.buttons do
		table.insert(Buttons, {
			text = Button.text,
			variant = Button.variant,
			onActivated = Button.onActivated,
			isDisabled = Button.isDisabled,
			isLoading = Button.isLoading
		})
	end
	return ReactModule.createElement(ButtonGroup, {
		buttons = Buttons,
		orientation = Orientation.Vertical,
		LayoutOrder = Frame.LayoutOrder or 3,
		testId = Frame.testId or "account-upgrade-dialog-actions"
	})
end