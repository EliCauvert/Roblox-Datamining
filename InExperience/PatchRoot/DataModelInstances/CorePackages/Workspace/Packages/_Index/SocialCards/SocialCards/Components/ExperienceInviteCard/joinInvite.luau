-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script.Parent
local Parent1 = Parent:FindFirstAncestor("SocialCards").Parent
local AnalyticsReporters = require(Parent1.Analytics).AnalyticsReporters
local ExperienceServiceModule = require(Parent1.ExperienceService)
local RobloxAppSessionizationModule = require(Parent1.RobloxAppSessionization)
local DiscoveryAnalyticsModule = require(Parent1.DiscoveryAnalytics)
local FFlagEnableExperienceInviteCardJoinAnalytics = require(Parent1.SharedFlags).FFlagEnableExperienceInviteCardJoinAnalytics
local FFlagExperienceInviteCardFollowInviterModule = require(Parent:FindFirstAncestor("SocialCards").Flags.FFlagExperienceInviteCardFollowInviter)
local _ = require(Parent.InviteTypes)
local LeaveCurrentExperienceModule = require(Parent.leaveCurrentExperience)
local LogJoinClickFunction = require(Parent.logJoinClick).logJoinClick
local ExperienceService = ExperienceServiceModule.ExperienceService
local GameParams = ExperienceServiceModule.GameParams
local EventIngest = AnalyticsReporters.EventIngest
local SessionType = RobloxAppSessionizationModule.SessionType
local SetGamePlaySessionFunction = RobloxAppSessionizationModule.SetGamePlaySession
local GamePlayIntent = DiscoveryAnalyticsModule.Events.gamePlayIntent
local ChatInviteCard = DiscoveryAnalyticsModule.Constants.Context.ChatInviteCard

return function(p1, p2)
	-- upvalues: FFlagEnableExperienceInviteCardJoinAnalytics (copy), SetGamePlaySessionFunction (copy), SessionType (copy), LogJoinClickFunction (copy), GamePlayIntent (copy), EventIngest (copy), ChatInviteCard (copy), GameParams (copy), FFlagExperienceInviteCardFollowInviterModule (copy), LeaveCurrentExperienceModule (copy), ExperienceService (copy)
	local PlaceId = p1.placeId
	local v1: ((any) -> ())? = nil
	
	if FFlagEnableExperienceInviteCardJoinAnalytics then
		pcall(function()
			-- upvalues: SetGamePlaySessionFunction (upval), SessionType (upval), LogJoinClickFunction (upval), p2 (copy), PlaceId (copy)
			SetGamePlaySessionFunction(game:GetService("SessionService"), SessionType.StructuralIdentifier.GamePlayFromChat, true)
			LogJoinClickFunction({ conversationId = p2.conversationId, placeId = PlaceId })
		end)
		
		v1 = function(JoinAttemptId)
			-- upvalues: GamePlayIntent (upval), EventIngest (upval), ChatInviteCard (upval), PlaceId (copy), p2 (copy)
			pcall(GamePlayIntent, EventIngest.new(game:GetService("EventIngestService")), ChatInviteCard, {
				placeId = PlaceId,
				rootPlaceId = tonumber(p2.rootPlaceId),
				universeId = p2.universeId,
				conversationId = p2.conversationId,
				joinAttemptId = JoinAttemptId
			})
		end
	end
	local FromParamsResult = GameParams.fromParams({
		placeId = tonumber(PlaceId),
		userId = if FFlagExperienceInviteCardFollowInviterModule and p1.followUserId then tonumber(p1.followUserId) else nil,
		gameInstanceId = p1.gameInstanceId,
		launchData = p1.launchData,
		referredByPlayerId = if FFlagExperienceInviteCardFollowInviterModule and p1.referredByPlayerId then tonumber(p1.referredByPlayerId) else nil,
		referralPage = ChatInviteCard
	})
	LeaveCurrentExperienceModule()
	ExperienceService:LaunchExperience(FromParamsResult, ChatInviteCard, v1)
end