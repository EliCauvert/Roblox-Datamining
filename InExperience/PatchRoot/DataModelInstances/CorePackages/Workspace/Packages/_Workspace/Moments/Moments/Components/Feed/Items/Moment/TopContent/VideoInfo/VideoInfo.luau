local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local SignalsReactModule = require(Parent.SignalsReact)
local MomentContextModule = require(script.Parent.Parent.Parent.MomentContext)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsReactionCountOpensPostInsights = SharedFlagsModule.FFlagMomentsReactionCountOpensPostInsights
local FFlagMomentsReactionCountAnalytics = SharedFlagsModule.FFlagMomentsReactionCountAnalytics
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
	-- upvalues: MomentContextModule (copy), UseSignalStateFunction (copy), FFlagMomentsRenderAvatarPostsInFeed (copy), GetMomentsCapabilitiesFunction (copy), UseMomentsSessionFunction (copy), ReactModule (copy), DebugInfoModule (copy), CreatorAttributionModule (copy), DescriptionModule (copy), ReactionsModule (copy), FFlagMomentsReactionCountOpensPostInsights (copy), FFlagMomentsReactionCountAnalytics (copy), StatusChipModule (copy), View (copy)
	local Kind = UseSignalStateFunction(MomentContextModule.useMoment().store.getData).kind
	local IsExperience: boolean = Kind == "experience" or FFlagMomentsRenderAvatarPostsInFeed and Kind == "avatar"
	local IsEdpVideo: boolean = Frame.moment ~= nil and Frame.moment.entityType == "edpVideo"
	local UseSignalStateResult = UseSignalStateFunction(GetMomentsCapabilitiesFunction(false).getIsEngagementMetricsEnabled)
	local t = {}
	
	if not UseSignalStateFunction(UseMomentsSessionFunction().getHideDetails) then
		t.DebugInfo = ReactModule.createElement(DebugInfoModule, { LayoutOrder = 0 })
		t.CreatorAttribution = if IsExperience and not IsEdpVideo then ReactModule.createElement(CreatorAttributionModule, { LayoutOrder = 1 }) else nil
		t.Description = ReactModule.createElement(DescriptionModule, { LayoutOrder = 2 })
		t.Reactions = if IsExperience and UseSignalStateResult then ReactModule.createElement(ReactionsModule, {
			LayoutOrder = 3,
			moment = if FFlagMomentsReactionCountOpensPostInsights or FFlagMomentsReactionCountAnalytics then Frame.moment else nil
		}) else nil
		t.StatusChip = ReactModule.createElement(StatusChipModule, { LayoutOrder = 4 })
	end
	return ReactModule.createElement(View, {
		tag = "col align-x-left align-y-bottom grow gap-small auto-y",
		LayoutOrder = Frame.LayoutOrder
	}, t)
end)