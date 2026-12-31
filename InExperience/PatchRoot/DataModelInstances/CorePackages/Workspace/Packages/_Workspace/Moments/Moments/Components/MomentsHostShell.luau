local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsSessionContextModule = require(Moments.Stores.GetMomentsStore.MomentsSessionContext)
local MomentsHostContextModule = require(Moments.MomentsHostContext)
local _ = require(Moments.Stores.GetMomentsStore.createMomentsStore)
local ExperienceDetailsSheet = require(Moments.ExperienceDetailsSheet).ExperienceDetailsSheet
local GetExperienceDetailsSheetStoreModule = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local ToastOverlayModule = require(Moments.Components.ToastOverlay)

local function getPostStatusCardContainer()
	-- upvalues: Moments (copy)
	return require(Moments.Components.PostFeedback.PostStatusCard.PostStatusCardContainer)
end

local UseIsTopMomentsShellModule = require(Moments.Hooks.useIsTopMomentsShell)
local FFlagMomentsCreateAvatarPosts = SharedFlagsModule.FFlagMomentsCreateAvatarPosts
local FFlagMomentsOverlaysInTopShellOnly = SharedFlagsModule.FFlagMomentsOverlaysInTopShellOnly
local FFlagMomentsToastOverlayAboveSheets = SharedFlagsModule.FFlagMomentsToastOverlayAboveSheets
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsAvatarLookTryOn = SharedFlagsModule.FFlagMomentsAvatarLookTryOn
local FFlagProfileRenderAvatarMoments = SharedFlagsModule.FFlagProfileRenderAvatarMoments
local FFlagMomentsPostFeedbackResultCards = SharedFlagsModule.FFlagMomentsPostFeedbackResultCards
local SheetModule = if FFlagMomentsComments then require(Moments.Components.Comments.Sheet) else nil
local FFlagMomentsCreatorAnalytics = SharedFlagsModule.FFlagMomentsCreatorAnalytics
local PostInsightsModule = if FFlagMomentsCreatorAnalytics then require(Moments.Components.PostInsights) else nil
local FFlagMomentsEngagementToasts = SharedFlagsModule.FFlagMomentsEngagementToasts
local ActivitySubscriptionModule = if FFlagMomentsEngagementToasts then require(Moments.Engagement.activitySubscription) else nil
local GetNextToastCoordinatorModule = if FFlagMomentsEngagementToasts then require(Moments.Engagement.GetNextToastCoordinator) else nil
local EngagementToastPresenterModule = if FFlagMomentsEngagementToasts then require(Moments.Engagement.EngagementToastPresenter) else nil

local function closeSheets(p1)
	-- upvalues: GetExperienceDetailsSheetStoreModule (copy), SheetModule (copy), PostInsightsModule (copy)
	GetExperienceDetailsSheetStoreModule(false).close()
	
	if SheetModule ~= nil then
		local CommentsSheetStore = SheetModule.getCommentsSheetStore(false)
		
		if CommentsSheetStore.getIsOpen(false) then
			CommentsSheetStore.close(if p1 == "popped" then "unmounted" else "navigation_hidden")
		end
	end
	if PostInsightsModule ~= nil then
		PostInsightsModule.getPostInsightsPageStore(false).close()
	end
end

local function ignoreTopShellChange(_) end

return function(p1)
	-- upvalues: FFlagMomentsOverlaysInTopShellOnly (copy), FFlagProfileRenderAvatarMoments (copy), FFlagMomentsToastOverlayAboveSheets (copy), UseIsTopMomentsShellModule (copy), closeSheets (copy), ignoreTopShellChange (copy), ReactModule (copy), FFlagMomentsCreateAvatarPosts (copy), FFlagMomentsAvatarLookTryOn (copy), FFlagMomentsEngagementToasts (copy), ActivitySubscriptionModule (copy), GetNextToastCoordinatorModule (copy), MomentsSessionContextModule (copy), MomentsHostContextModule (copy), ExperienceDetailsSheet (copy), FFlagMomentsComments (copy), SheetModule (copy), FFlagMomentsCreatorAnalytics (copy), PostInsightsModule (copy), FFlagMomentsPostFeedbackResultCards (copy), getPostStatusCardContainer (copy), ToastOverlayModule (copy), EngagementToastPresenterModule (copy)
	local NoFFlagMomentsToastOverlayAboveSheets = not FFlagMomentsOverlaysInTopShellOnly and not FFlagProfileRenderAvatarMoments and not FFlagMomentsToastOverlayAboveSheets or UseIsTopMomentsShellModule(if FFlagMomentsOverlaysInTopShellOnly then closeSheets else ignoreTopShellChange)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagProfileRenderAvatarMoments (upval), NoFFlagMomentsToastOverlayAboveSheets (ref), p1 (copy), FFlagMomentsCreateAvatarPosts (upval), FFlagMomentsAvatarLookTryOn (upval)
		return {
			isTopShell = if FFlagProfileRenderAvatarMoments then NoFFlagMomentsToastOverlayAboveSheets else nil,
			openProfile = p1.openProfile,
			openOwnMoments = p1.openOwnMoments,
			openAvatarMomentsCreation = if FFlagMomentsCreateAvatarPosts then p1.openAvatarMomentsCreation else nil,
			openMomentsFeedReport = p1.openMomentsFeedReport,
			openAvatarLookTryOn = if FFlagMomentsAvatarLookTryOn then p1.openAvatarLookTryOn else nil,
			openMomentCommentReport = p1.openMomentCommentReport,
			openBlockUser = p1.openBlockUser
		}
	end, {
		if FFlagProfileRenderAvatarMoments then NoFFlagMomentsToastOverlayAboveSheets else nil,
		p1.openProfile, p1.openOwnMoments,
		if FFlagMomentsCreateAvatarPosts then p1.openAvatarMomentsCreation else nil,
		p1.openMomentsFeedReport, p1.openMomentCommentReport, p1.openBlockUser,
		if FFlagMomentsAvatarLookTryOn then p1.openAvatarLookTryOn else nil
	})
	
	if FFlagMomentsEngagementToasts and ActivitySubscriptionModule ~= nil and GetNextToastCoordinatorModule ~= nil then
		local SubscribeFunction = ActivitySubscriptionModule.subscribe
		ReactModule.useEffect(function()
			-- upvalues: GetNextToastCoordinatorModule (copy), SubscribeFunction (copy)
			local NextToastCoordinatorModule = GetNextToastCoordinatorModule(false)
			SubscribeFunction({
				onActivityPing = NextToastCoordinatorModule.ping,
				onReconnected = function()
					-- upvalues: NextToastCoordinatorModule (copy)
					NextToastCoordinatorModule.request("live")
				end
			})
		end, {})
	end
	local NoFFlagMomentsOverlaysInTopShellOnly = not FFlagMomentsOverlaysInTopShellOnly or NoFFlagMomentsToastOverlayAboveSheets
	
	return ReactModule.createElement(MomentsSessionContextModule.MomentsSessionContext.Provider, { value = p1.sessionStore }, {
		Host = ReactModule.createElement(MomentsHostContextModule.MomentsHostContext.Provider, { value = UseMemoResult }, {
			Content = ReactModule.createElement(ReactModule.Fragment, nil, p1.children, if NoFFlagMomentsOverlaysInTopShellOnly then ReactModule.createElement(ExperienceDetailsSheet) else nil, if FFlagMomentsComments and SheetModule ~= nil and NoFFlagMomentsOverlaysInTopShellOnly then ReactModule.createElement(SheetModule.CommentsSheetContainer) else nil, if FFlagMomentsCreatorAnalytics and PostInsightsModule ~= nil and NoFFlagMomentsOverlaysInTopShellOnly then ReactModule.createElement(PostInsightsModule.PostInsightsPageContainer) else nil, if FFlagMomentsPostFeedbackResultCards and NoFFlagMomentsOverlaysInTopShellOnly then ReactModule.createElement(getPostStatusCardContainer()) else nil, if NoFFlagMomentsOverlaysInTopShellOnly then ReactModule.createElement(ToastOverlayModule, if FFlagMomentsToastOverlayAboveSheets then { isTopShell = NoFFlagMomentsToastOverlayAboveSheets } else nil) else nil, if FFlagMomentsEngagementToasts and EngagementToastPresenterModule ~= nil and NoFFlagMomentsOverlaysInTopShellOnly then ReactModule.createElement(EngagementToastPresenterModule) else nil)
		})
	})
end