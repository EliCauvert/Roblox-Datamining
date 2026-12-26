-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Icon = FoundationModule.Icon
local UseTokensFunction = FoundationModule.Hooks.useTokens
local IconSize = FoundationModule.Enums.IconSize
local FFlagAXItemCardComponentsMemo = require(Parent.AvatarExperienceFlags).FFlagAXItemCardComponentsMemo

local function ItemCardIcon(Frame)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Icon (copy), IconSize (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(Icon, {
		name = Frame.icon,
		style = Frame.iconStyle or UseTokensResult.Color.Content.Emphasis,
		size = IconSize.Small,
		LayoutOrder = Frame.LayoutOrder,
		testId = `icon-{Frame.icon}`
	})
end

return if FFlagAXItemCardComponentsMemo then ReactModule.memo(ItemCardIcon) else ItemCardIcon