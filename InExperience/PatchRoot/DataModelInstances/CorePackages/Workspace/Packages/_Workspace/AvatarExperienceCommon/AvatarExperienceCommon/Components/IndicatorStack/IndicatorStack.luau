-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local ReactModule = require(Parent.React)
local ItemCardComponents = require(Parent.AvatarExperienceUIKit).ItemCardComponents
local ItemCardBadge = ItemCardComponents.ItemCardBadge
local ItemCardIndicatorStack = ItemCardComponents.ItemCardIndicatorStack
local ItemCardStatus = ItemCardComponents.ItemCardStatus
local ItemCardIcon = ItemCardComponents.ItemCardIcon
local _ = require(AvatarExperienceCommon.Utils.shouldRenderIndicatorStack)

local function renderStatusContent(StatusContent)
	-- upvalues: ReactModule (copy), ItemCardStatus (copy), ItemCardBadge (copy), ItemCardIcon (copy)
	if StatusContent.type == "text" then
		return ReactModule.createElement(ItemCardStatus, { text = StatusContent.text })
	elseif StatusContent.type == "badge" then
		return ReactModule.createElement(ItemCardBadge, {
			content = StatusContent.content,
			displayBorder = StatusContent.displayBorder
		})
	else
		return ReactModule.createElement(ItemCardIcon, { icon = StatusContent.icon })
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), ItemCardIndicatorStack (copy), renderStatusContent (copy), ItemCardBadge (copy)
	return ReactModule.createElement(ItemCardIndicatorStack, {
		statusSlot = if p1.statusContent then renderStatusContent(p1.statusContent) else nil,
		itemTypeSlot = if p1.itemTypeContent then ReactModule.createElement(ItemCardBadge, { content = p1.itemTypeContent }) else nil
	})
end