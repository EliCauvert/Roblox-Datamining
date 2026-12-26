-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SquadExternalContractContextModule = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local UseCurrentSquadParentChannelIdModule = require(SquadsCore.Hooks.useCurrentSquadParentChannelId)
local ReactModule = require(Parent.React)
local GetFFlagEnablePartyVoiceOnlyForUnfilteredThreadsModule = require(SquadsCore.Flags.GetFFlagEnablePartyVoiceOnlyForUnfilteredThreads)

function useIsCurrentSquadPartyVoiceEligible()
	-- upvalues: ReactModule (copy), SquadExternalContractContextModule (copy), UseCurrentSquadParentChannelIdModule (copy)
	return ReactModule.useContext(SquadExternalContractContextModule).useParentChannelIsPartyVoiceEligible(UseCurrentSquadParentChannelIdModule() or "")
end

return if GetFFlagEnablePartyVoiceOnlyForUnfilteredThreadsModule() then useIsCurrentSquadPartyVoiceEligible else function(): boolean
	return true
end