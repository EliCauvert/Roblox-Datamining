-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagJoinabilityCTAContextCopy = SharedFlagsModule.FFlagJoinabilityCTAContextCopy
local FFlagJoinabilityCTARefactor = SharedFlagsModule.FFlagJoinabilityCTARefactor

return {
	[UserCtaAction.JoinExperience] = "Feature.Profile.Action.JoinGame",
	[UserCtaAction.PlayExperience] = if FFlagJoinabilityCTAContextCopy then "Feature.ExperienceDetails.PlayButtonText.Play" elseif FFlagJoinabilityCTARefactor then "Feature.Profile.Action.JoinGame" else nil,
	[UserCtaAction.Chat] = "Feature.Profile.Action.Chat",
	[UserCtaAction.ViewProfile] = "Feature.Profile.Action.ViewProfile",
	[UserCtaAction.UnlockExperience] = "Feature.ExperienceDetails.PlayButtonText.Unlock"
}