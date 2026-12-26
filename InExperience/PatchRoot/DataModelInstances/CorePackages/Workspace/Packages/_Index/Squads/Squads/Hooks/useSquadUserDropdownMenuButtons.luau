-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local CrossExperienceVoiceModule = require(Parent.CrossExperienceVoice)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local DependenciesModule = require(Squads.dependencies)
local React = DependenciesModule.React
local SharedFlags = DependenciesModule.SharedFlags
local IsPresenceJoinableModule = require(Squads.Common.isPresenceJoinable)
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local ConstantsModule = require(Parent.SquadsCore.Constants)
local HooksModule = require(Parent.SquadsCore.Hooks)
local UseIsLocalPlayerPartyVoiceEligibleFunction = HooksModule.useIsLocalPlayerPartyVoiceEligible
local UseIsUserPartyVoiceEligibleFunction = HooksModule.useIsUserPartyVoiceEligible
local UseIsCurrentSquadPartyVoiceEligibleFunction = HooksModule.useIsCurrentSquadPartyVoiceEligible
local UseBackgroundExperienceFunction = CrossExperienceVoiceModule.Hooks.useBackgroundExperience
local UseCurrentSquadParentChannelIdFunction = HooksModule.useCurrentSquadParentChannelId
local GetFFlagEnableCrossExpVoiceFunction = SharedFlags.GetFFlagEnableCrossExpVoice

return function(p1, p2)
	-- upvalues: UseLocalUserIdFunction (copy), GetFFlagEnableCrossExpVoiceFunction (copy), UseBackgroundExperienceFunction (copy), React (copy), UseIsLocalPlayerPartyVoiceEligibleFunction (copy), UseIsUserPartyVoiceEligibleFunction (copy), UseIsCurrentSquadPartyVoiceEligibleFunction (copy), SquadExternalContractContext (copy), UseCurrentSquadParentChannelIdFunction (copy), UseGetPresenceByUserIdFunction (copy), IsPresenceJoinableModule (copy), ConstantsModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local IsTextMatch = tostring(UseLocalUserIdResult) == tostring(p1)
	local UseBackgroundExperienceResult = nil
	local UseMemoResult = nil
	local VoiceIneligibleButton = false
	local MuteVoiceButton = false
	
	if GetFFlagEnableCrossExpVoiceFunction() then
		local Number = if p1 then tonumber(p1) else nil
		UseBackgroundExperienceResult = UseBackgroundExperienceFunction()
		UseMemoResult = React.useMemo(function()
			-- upvalues: UseBackgroundExperienceResult (ref)
			return if UseBackgroundExperienceResult then UseBackgroundExperienceResult.voiceChannelId else nil
		end, { UseBackgroundExperienceResult })
		
		if Number then
			local UseIsLocalPlayerPartyVoiceEligibleResult = UseIsLocalPlayerPartyVoiceEligibleFunction()
			local UseIsUserPartyVoiceEligibleResult = UseIsUserPartyVoiceEligibleFunction(Number)
			local IsUseIsCurrentSquadPartyVoiceEligibleResult = UseIsCurrentSquadPartyVoiceEligibleFunction() == true
			VoiceIneligibleButton = IsUseIsCurrentSquadPartyVoiceEligibleResult and (UseIsLocalPlayerPartyVoiceEligibleResult and not UseIsUserPartyVoiceEligibleResult)
			MuteVoiceButton = UseIsLocalPlayerPartyVoiceEligibleResult and (IsUseIsCurrentSquadPartyVoiceEligibleResult and (UseIsUserPartyVoiceEligibleResult and not IsTextMatch))
		end
	end
	local UseGetConversationFromIdResult = React.useContext(SquadExternalContractContext).useGetConversationFromId(UseCurrentSquadParentChannelIdFunction() or "")
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction((tostring(p1)))
	
	return React.useMemo(function()
		-- upvalues: VoiceIneligibleButton (ref), IsPresenceJoinableModule (upval), UseGetPresenceByUserIdResult (copy), UseGetConversationFromIdResult (copy), ConstantsModule (upval), UseLocalUserIdResult (copy), p2 (copy), UseMemoResult (ref), IsTextMatch (copy), MuteVoiceButton (ref)
		local List = {}
		
		for i, Value in {
			VoiceIneligibleButton = VoiceIneligibleButton,
			JoinButton = IsPresenceJoinableModule(UseGetPresenceByUserIdResult),
			RemoveUserButton = UseGetConversationFromIdResult and (UseGetConversationFromIdResult.type == ConstantsModule.CONVERSATION_CHANNEL_GROUP_TYPE and UseGetConversationFromIdResult.initiator == UseLocalUserIdResult),
			ViewProfileButton = not p2,
			ReportButton = UseMemoResult and not IsTextMatch,
			MuteVoiceButton = MuteVoiceButton
		} do
			if Value then
				table.insert(List, i)
			end
		end
		return List
	end, {
		VoiceIneligibleButton, p2, UseMemoResult, IsTextMatch,
		UseGetPresenceByUserIdResult, UseGetConversationFromIdResult,
		UseLocalUserIdResult, MuteVoiceButton
	})
end