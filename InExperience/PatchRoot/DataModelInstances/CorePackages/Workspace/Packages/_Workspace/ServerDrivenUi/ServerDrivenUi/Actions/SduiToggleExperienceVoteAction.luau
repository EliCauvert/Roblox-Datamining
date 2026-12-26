-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydrationModule = require(Parent.DataHydration)
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local FoundationModule = require(Parent.Foundation)
local Game1 = DataHydrationModule.Game
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetSduiClientPageScopeFunction = SduiCoreSystemModule.getSduiClientPageScope
local GameVoteFunction = DiscoveryAnalyticsModule.Events.gameVote
local GetSduiPageEntrySnackbarStoreFunction = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore
local GetFFlagEdpPlayerFeedbackEnabledFunction = SharedFlagsModule.GetFFlagEdpPlayerFeedbackEnabled
local FFlagLuaAppAddUniverseIdToEngagementEvents = SharedFlagsModule.FFlagLuaAppAddUniverseIdToEngagementEvents

local function convertBooleanToVoteForAnalytics(Enabled): string --[[ Line: 28 | Recovered 2 calls inlined by the compiler ]]
	return if Enabled == true then "UpVoted" elseif Enabled == false then "DownVoted" else "NotVoted"
end

return function(p1, _, p2, _)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), Game1 (copy), Players (copy), GameVoteFunction (copy), FFlagLuaAppAddUniverseIdToEngagementEvents (copy), GetFFlagEdpPlayerFeedbackEnabledFunction (copy), GetSduiClientPageScopeFunction (copy), SignalsModule (copy), GetSduiPageEntrySnackbarStoreFunction (copy), FoundationModule (copy), convertBooleanToVoteForAnalytics (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing action params",
			name = SduiActionType.ToggleExperienceVote
		}, p2.appPage)
		
		return
	end
	local UniverseId = ActionParams.universeId
	local VoteDirection = ActionParams.voteDirection
	local PlaceId = ActionParams.placeId
	
	if UniverseId == nil or typeof(UniverseId) ~= "string" or VoteDirection == nil or typeof(VoteDirection) ~= "boolean" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing universeId or voteDirection",
			name = SduiActionType.ToggleExperienceVote
		}, p2.appPage)
		
		return
	end
	local Ctx = ActionParams.ctx or ""
	local VotesStore = Game1.getVotesStore(false)
	local DataResult = VotesStore.getUserVote(UniverseId).data(false)
	local UserVote = if DataResult then DataResult.userVote else nil
	local VoteDirection1 = if UserVote == VoteDirection then nil else VoteDirection
	GameVoteFunction({
		uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
		placeId = tostring(PlaceId),
		vote = convertBooleanToVoteForAnalytics(VoteDirection1),
		prevVote = convertBooleanToVoteForAnalytics(UserVote),
		targetId = if FFlagLuaAppAddUniverseIdToEngagementEvents then UniverseId else nil
	}, Ctx)
	
	if GetFFlagEdpPlayerFeedbackEnabledFunction() and PlaceId then
		Game1.getUserVoteFeedbackMetadataStore(false).clearItem(PlaceId)
		
		if p2.configKey then
			GetSduiClientPageScopeFunction(p2.configKey).set("showPlayerFeedback", false)
		end
	end
	local UpdateUserVoteResult = VotesStore.updateUserVote(UniverseId, VoteDirection1)
	local T = {}
	T.dispose = SignalsModule.createEffect(function(p3)
		-- upvalues: UpdateUserVoteResult (copy), p2 (copy), GetSduiPageEntrySnackbarStoreFunction (upval), FoundationModule (upval), GetFFlagEdpPlayerFeedbackEnabledFunction (upval), PlaceId (copy), Game1 (upval), GetSduiClientPageScopeFunction (upval), T (copy)
		local UpdateUserVoteResultResult = UpdateUserVoteResult(p3)
		
		if UpdateUserVoteResultResult == nil then return end
		if UpdateUserVoteResultResult.type == "error" then
			local ConfigKey = p2.configKey
			
			if ConfigKey then
				local Str = "Feature.Toast.VoteError.Default"
				local ReasonForNotVoteable = UpdateUserVoteResultResult.reasonForNotVoteable
				
				if ReasonForNotVoteable == "PlayGame" then
					Str = "Feature.Toast.VoteError.PlayGame"
				elseif ReasonForNotVoteable == "FloodCheckThresholdMet" then
					Str = "Feature.Toast.VoteError.FloodCheckThresholdMet"
				elseif ReasonForNotVoteable == "AssetNotVoteable" then
					Str = "Feature.Toast.VoteError.AssetNotVoteable"
				end
				GetSduiPageEntrySnackbarStoreFunction().show(ConfigKey, {
					title = p2.dependencies.localization:Format(Str),
					icon = FoundationModule.Enums.IconName.TriangleExclamation
				})
			end
		elseif UpdateUserVoteResultResult.type == "success" then
			local UserVote = UpdateUserVoteResultResult.userVote
			
			if GetFFlagEdpPlayerFeedbackEnabledFunction() and UserVote ~= nil and PlaceId then
				Game1.getUserVoteFeedbackMetadataStore(false).getAndFetchUserVoteFeedbackMetadata(PlaceId)
				
				if p2.configKey then
					GetSduiClientPageScopeFunction(p2.configKey).set("showPlayerFeedback", true)
				end
			end
		end
		local DisposeFunction: () -> () = T.dispose
		
		if DisposeFunction then
			DisposeFunction()
			T.dispose = nil
		end
	end)
end