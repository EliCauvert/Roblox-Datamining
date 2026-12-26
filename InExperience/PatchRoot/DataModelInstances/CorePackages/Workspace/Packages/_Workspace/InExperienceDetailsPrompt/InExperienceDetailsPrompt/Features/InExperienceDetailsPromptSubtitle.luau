-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.DataHydration)
local VerifiedBadgesModule = require(Parent.VerifiedBadges)
local Text = require(Parent.Foundation).Text

return function(p1)
	-- upvalues: ReactModule (copy), VerifiedBadgesModule (copy), Text (copy)
	if p1.creator.hasVerifiedBadge then
		return ReactModule.createElement(VerifiedBadgesModule.EmojiWrapper, {
			emoji = VerifiedBadgesModule.emoji.verified,
			layoutOrder = p1.layoutOrder
		}, {
			CreatorName = ReactModule.createElement(Text, {
				tag = "text-body-large content-default auto-xy text-truncate-split padding-right-xxsmall",
				Text = p1.creator.name
			})
		})
	else
		return ReactModule.createElement(Text, {
			tag = "text-body-large content-default auto-xy text-truncate-split padding-right-xxsmall",
			Text = p1.creator.name,
			LayoutOrder = p1.layoutOrder
		})
	end
end