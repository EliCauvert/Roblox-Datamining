-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local VerifiedBadgesModule = require(Parent.VerifiedBadges)
local FFlagAXItemCardComponentsMemo = require(Parent.AvatarExperienceFlags).FFlagAXItemCardComponentsMemo

local function ItemCardCreatorName(Label)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Text (copy), VerifiedBadgesModule (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement(Text, {
		textStyle = UseTokensResult.Color.Content.Default,
		fontStyle = UseTokensResult.Typography.BodyMedium,
		LayoutOrder = Label.LayoutOrder,
		Text = if Label.hasVerifiedBadge then `{Label.name}{VerifiedBadgesModule.emoji.verified}` else Label.name,
		TextXAlignment = if Label.TextXAlignment then Label.TextXAlignment else Enum.TextXAlignment.Left,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextTruncate = Enum.TextTruncate.SplitWord
	})
end

return if FFlagAXItemCardComponentsMemo then ReactModule.memo(ItemCardCreatorName) else ItemCardCreatorName