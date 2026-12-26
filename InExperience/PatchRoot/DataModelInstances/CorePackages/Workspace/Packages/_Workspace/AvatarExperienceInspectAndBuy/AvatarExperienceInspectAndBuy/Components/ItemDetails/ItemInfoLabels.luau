-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local TwoPanelLabelWithDividerModule = require(AvatarExperienceInspectAndBuy.Components.Common.TwoPanelLabelWithDivider)

return function(Frame)
	-- upvalues: ReactModule (copy), TwoPanelLabelWithDividerModule (copy), FoundationModule (copy)
	local Elements = {}
	
	for LayoutOrder, ItemInfoLabel in Frame.itemInfoLabels do
		if ItemInfoLabel.isVisible then
			Elements[ItemInfoLabel.key] = ReactModule.createElement(TwoPanelLabelWithDividerModule, {
				showDivider = true,
				LayoutOrder = LayoutOrder,
				labelProps = ItemInfoLabel.labelProps
			})
		end
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "auto-y size-full-0 padding-top-medium col align-x-left align-y-top gap-small",
		LayoutOrder = Frame.LayoutOrder or 4
	}, Elements)
end