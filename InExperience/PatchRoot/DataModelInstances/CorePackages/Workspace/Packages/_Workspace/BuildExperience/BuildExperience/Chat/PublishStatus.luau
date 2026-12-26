-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local FFlagBuildExperienceModelPickerModule = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local UseSessionSummaryModule = require(script.Parent.useSessionSummary)

return {
	isPublishLatest = function(p1, p2)
		return p1 or p2
	end,
	usePublishStatus = function(p1)
		-- upvalues: ReactModule (copy), UniverseConfigurationModule (copy), SignalsReactModule (copy), FFlagBuildExperienceModelPickerModule (copy), LocalUserIdStore (copy), CreatorAgentChatModule (copy), UseSessionSummaryModule (copy)
		local UseSignalStateResult = SignalsReactModule.useSignalState(ReactModule.useMemo(function()
			-- upvalues: UniverseConfigurationModule (upval), p1 (copy)
			return UniverseConfigurationModule.getUniverseConfigurationStore().getAndFetchSummary(p1.universeId)
		end, { p1.universeId }).data)
		local UseSignalStateResult1 = if FFlagBuildExperienceModelPickerModule then SignalsReactModule.useSignalState(LocalUserIdStore.getCurrentUserId) else nil
		local HasPublishedTurn = UseSessionSummaryModule((ReactModule.useMemo(function()
			-- upvalues: CreatorAgentChatModule (upval), p1 (copy)
			return CreatorAgentChatModule.getCreatorAgentChatStore().getSessionForProject(p1.universeId, p1.placeId, p1.sessionId)
		end, {
			p1.universeId,
			p1.placeId,
			p1.sessionId,
			UseSignalStateResult1
		}))).hasPublishedTurn
		local IsActive = UseSignalStateResult ~= nil and UseSignalStateResult.isActive
		
		return {
			hasPublishedTurn = HasPublishedTurn,
			hasPublishedVersion = IsActive,
			isPublishLatest = IsActive or HasPublishedTurn
		}
	end
}