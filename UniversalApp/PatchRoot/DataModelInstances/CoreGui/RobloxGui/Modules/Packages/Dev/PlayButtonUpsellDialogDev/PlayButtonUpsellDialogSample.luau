local Parent = script:FindFirstAncestor("PlayButtonUpsellDialogDev").Parent.Parent
local _ = Parent.PlayButtonUpsellDialog
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		titleText = ConstantGetterModule("Get Roblox Premium"),
		bodyText = ConstantGetterModule("Subscribe to join this experience. <u>Learn more</u>"),
		hasLink = ConstantGetterModule(true),
		actions = ConstantGetterModule({
			{
				text = "Cancel",
				variant = "Standard",
				onActivated = noop
			},
			{
				text = "Subscribe",
				variant = "Emphasis",
				onActivated = noop
			}
		}),
		onActionActivated = noop,
		onCancelActivated = noop,
		onLinkActivated = noop
	}
end