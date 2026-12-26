-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local RoactUtilsModule = require(Parent.RoactUtils)
local FFlagEnableCallCardModule = require(SocialCards.Flags.FFlagEnableCallCard)
local FFlagEnableExperienceInviteCard = require(Parent.SharedFlags).FFlagEnableExperienceInviteCard
local CreateLazyComponentFunction = RoactUtilsModule.Components.createLazyComponent
local CardComponent = {
	scheduled_group_up = CreateLazyComponentFunction(function()
		-- upvalues: SocialCards (copy)
		return require(SocialCards.Components).ScheduledSquadCard
	end),
	group_up = CreateLazyComponentFunction(function()
		-- upvalues: SocialCards (copy)
		return require(SocialCards.Components).SquadCard.SquadCard
	end)
}

if FFlagEnableCallCardModule then
	CardComponent.call = CreateLazyComponentFunction(function()
		-- upvalues: SocialCards (copy)
		return require(SocialCards.Components.CallCard)
	end)
end
if FFlagEnableExperienceInviteCard then
	CardComponent.experience_invite = CreateLazyComponentFunction(function()
		-- upvalues: SocialCards (copy)
		return require(SocialCards.Components.ExperienceInviteCard)
	end)
end
return { CardComponent = CardComponent }