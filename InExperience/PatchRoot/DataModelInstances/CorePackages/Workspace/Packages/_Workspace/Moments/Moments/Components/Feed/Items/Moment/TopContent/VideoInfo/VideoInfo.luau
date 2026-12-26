-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentContextModule = require(script.Parent.Parent.Parent.MomentContext)
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsReactionCountOpensPostInsightsModule = require(Moments.Flags.FFlagMomentsReactionCountOpensPostInsights)
local FFlagMomentsReactionCountAnalyticsModule = require(Moments.Flags.FFlagMomentsReactionCountAnalytics)
local CreatorAttributionModule = require(script.Parent.CreatorAttribution)
local DebugInfoModule = require(script.Parent.DebugInfo)
local DescriptionModule = require(script.Parent.Description)
local ReactionsModule = require(script.Parent.Reactions)
local StatusChipModule = require(script.Parent.StatusChip)
local UseMomentsSessionFunction = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local View = FoundationModule.View
local GetMomentsCapabilitiesFunction = MomentsCommonModule.Stores.GetMomentsCapabilities
local UseSignalStateFunction = SignalsReactModule.useSignalState

return ReactModule.memo(function(Frame)
	-- upvalues: MomentContextModule (copy), UseSignalStateFunction (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), FFlagMomentsServeEDPVideos (copy), GetMomentsCapabilitiesFunction (copy), UseMomentsSessionFunction (copy), ReactModule (copy), DebugInfoModule (copy), CreatorAttributionModule (copy), DescriptionModule (copy), ReactionsModule (copy), FFlagMomentsReactionCountOpensPostInsightsModule (copy), FFlagMomentsReactionCountAnalyticsModule (copy), StatusChipModule (copy), View (copy)
	local Kind = UseSignalStateFunction(MomentContextModule.useMoment().store.getData).kind
	local IsExperience: boolean = Kind == "experience" or FFlagMomentsRenderAvatarPostsInFeed and Kind == "avatar"
	local IsEdpVideo = if FFlagMomentsServeEDPVideos then Frame.moment ~= nil and Frame.moment.entityType == "edpVideo" else nil
	local UseSignalStateResult = UseSignalStateFunction(GetMomentsCapabilitiesFunction(false).getIsEngagementMetricsEnabled)
	local T = {}
	
	if not UseSignalStateFunction(UseMomentsSessionFunction().getHideDetails) then
		T.DebugInfo = ReactModule.createElement(DebugInfoModule, { LayoutOrder = 0 })
		T.CreatorAttribution = if IsExperience and (not FFlagMomentsServeEDPVideos or not IsEdpVideo) then ReactModule.createElement(CreatorAttributionModule, { LayoutOrder = 1 }) else nil
		T.Description = ReactModule.createElement(DescriptionModule, { LayoutOrder = 2 })
		T.Reactions = if IsExperience and UseSignalStateResult then ReactModule.createElement(ReactionsModule, {
			LayoutOrder = 3,
			moment = if FFlagMomentsReactionCountOpensPostInsightsModule or FFlagMomentsReactionCountAnalyticsModule then Frame.moment else nil
		}) else nil
		T.StatusChip = ReactModule.createElement(StatusChipModule, { LayoutOrder = 4 })
	end
	return ReactModule.createElement(View, {
		tag = "col align-x-left align-y-bottom grow gap-small auto-y",
		LayoutOrder = Frame.LayoutOrder
	}, T)
end)