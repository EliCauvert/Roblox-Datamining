-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local RoactUtilsModule = require(Parent.RoactUtils)
local MomentsCommonModule = require(Parent.MomentsCommon)
local MomentsModule = require(Parent.Moments)
local GenericAbuseReportingModule = require(Parent.GenericAbuseReporting)
local CentralOverlayModule = require(Parent.CentralOverlay)
local OpenGameDetailsFunction = require(Parent.GameDetail).OpenGameDetails
local UseOpenBlockingModalModule = require(Parent.MomentsCommon.useOpenBlockingModal)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagMomentsOptimisticProfilePending = SharedFlagsModule.FFlagMomentsOptimisticProfilePending
local FFlagEnableMomentsCommentReporting = SharedFlagsModule.FFlagEnableMomentsCommentReporting
local FFlagEnableMomentsCommentBlocking = SharedFlagsModule.FFlagEnableMomentsCommentBlocking
local FFlagAbuseReportSubmissionTargetV4 = SharedFlagsModule.FFlagAbuseReportSubmissionTargetV4
local FFlagMomentsServeEDPVideos = SharedFlagsModule.FFlagMomentsServeEDPVideos
local FFlagAbuseReportAttributes = SharedFlagsModule.FFlagAbuseReportAttributes
local FFlagProfileRenderAvatarMoments = SharedFlagsModule.FFlagProfileRenderAvatarMoments
local FFlagProfileMomentsFeedAboveSplitPane = SharedFlagsModule.FFlagProfileMomentsFeedAboveSplitPane
local SplitPaneStore = if FFlagProfileMomentsFeedAboveSplitPane then require(Parent.SplitPane).SplitPaneStore else nil
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local View = FoundationModule.View
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local AbuseVector = GenericAbuseReportingModule.Enums.AbuseVector
local OpenDynamicAbuseReportFunction = GenericAbuseReportingModule.Thunks.OpenDynamicAbuseReport
local CloseCentralOverlayFunction = CentralOverlayModule.Thunks.CloseCentralOverlay
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent
local EventNames = MomentsCommonModule.Analytics.EventNames
local UseNavigationFunction = NavigationModule.useNavigation
local ReportEdpVideo = MomentsModule.reportEdpVideo
local MomentsImmersivePresentation = MomentsModule.MomentsImmersivePresentation
local ImmersiveFeedKind = MomentsModule.Constants.ImmersiveFeedKind
local ReportMomentFunction = MomentsModule.reportMoment

return function()
	-- upvalues: UseNavigationFunction (copy), FFlagMomentsOptimisticProfilePending (copy), ReactModule (copy), FireAnalyticsEventFunction (copy), EventNames (copy), UseDispatchFunction (copy), FFlagMomentsServeEDPVideos (copy), CloseCentralOverlayFunction (copy), OpenGameDetailsFunction (copy), OpenDynamicAbuseReportFunction (copy), AbuseVector (copy), FFlagAbuseReportAttributes (copy), ReportEdpVideo (copy), ReportMomentFunction (copy), FFlagAbuseReportSubmissionTargetV4 (copy), FFlagEnableMomentsCommentReporting (copy), FFlagEnableMomentsCommentBlocking (copy), UseOpenBlockingModalModule (copy), UseScreenSizeFunction (copy), FFlagProfileMomentsFeedAboveSplitPane (copy), UseSignalStateFunction (copy), SplitPaneStore (copy), View (copy), FFlagProfileRenderAvatarMoments (copy), MomentsImmersivePresentation (copy), ImmersiveFeedKind (copy)
	local UseNavigationResult = UseNavigationFunction()
	local ExtraPropsParam = UseNavigationResult.getParam("extraProps")
	local TargetUserId = if ExtraPropsParam and ExtraPropsParam.targetUserId then ExtraPropsParam.targetUserId else 0
	local InitialIndex = if ExtraPropsParam and ExtraPropsParam.initialIndex then ExtraPropsParam.initialIndex else 1
	local InitialMomentId = if FFlagMomentsOptimisticProfilePending and ExtraPropsParam ~= nil then ExtraPropsParam.initialMomentId else nil
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FireAnalyticsEventFunction (upval), EventNames (upval), TargetUserId (copy), UseNavigationResult (copy)
		FireAnalyticsEventFunction(EventNames.ProfileClosePressed, { userId = tostring(TargetUserId) })
		UseNavigationResult.goBack()
	end, { UseNavigationResult.goBack, TargetUserId })
	local UseDispatchResult = UseDispatchFunction()
	local UseResult1 = ReactModule.useCallback(function(p1)
		-- upvalues: FFlagMomentsServeEDPVideos (upval), UseDispatchResult (copy), CloseCentralOverlayFunction (upval), OpenGameDetailsFunction (upval), UseNavigationResult (copy), OpenDynamicAbuseReportFunction (upval), AbuseVector (upval), FFlagAbuseReportAttributes (upval), ReportEdpVideo (upval), ReportMomentFunction (upval), FFlagAbuseReportSubmissionTargetV4 (upval)
		if FFlagMomentsServeEDPVideos and p1.isEdpVideo then
			local Flag1 = false
			UseDispatchResult(OpenDynamicAbuseReportFunction({
				abuseVector = AbuseVector.MomentsFeed,
				targetId = if FFlagAbuseReportAttributes then nil else p1.feedItemId,
				attributes = if FFlagAbuseReportAttributes then { isEdpVideo = true, targetId = p1.feedItemId } else nil,
				analyticsTargetId = if FFlagAbuseReportAttributes then p1.feedItemId else nil,
				onSubmit = function()
					-- upvalues: Flag1 (ref), p1 (copy)
					if not Flag1 then
						p1.onSubmit()
					end
				end,
				onClose = function()
					-- upvalues: p1 (copy), UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
					p1.onClose()
					UseDispatchResult(CloseCentralOverlayFunction())
				end,
				clientActionHandlers = {
					["moments-edp-video"] = ReportEdpVideo,
					["moments-edp-video-ip"] = function(_)
						-- upvalues: Flag1 (ref), p1 (copy), UseDispatchResult (upval), CloseCentralOverlayFunction (upval), OpenGameDetailsFunction (upval), UseNavigationResult (upval)
						Flag1 = true
						p1.onClose()
						UseDispatchResult(CloseCentralOverlayFunction())
						
						if p1.onEdpVideoIpReport then
							p1.onEdpVideoIpReport(function()
								-- upvalues: UseDispatchResult (upval), OpenGameDetailsFunction (upval), p1 (upval), UseNavigationResult (upval)
								UseDispatchResult(OpenGameDetailsFunction(p1.universeId, UseNavigationResult, { mountAsFullView = true, showBackButton = true }))
							end)
						end
						return {}
					end
				}
			}))
		else
			local Flag = false
			
			local function submitMomentsIp(_)
				-- upvalues: Flag (ref), p1 (copy), UseDispatchResult (upval), CloseCentralOverlayFunction (upval), ReportMomentFunction (upval)
				Flag = true
				
				local function showConfirmation(ReportCode) --[[ Line: 152 | Recovered 2 calls inlined by the compiler ]]
					-- upvalues: p1 (upval), UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
					p1.onClose()
					UseDispatchResult(CloseCentralOverlayFunction())
					
					if p1.onIpReportCode then
						p1.onIpReportCode(ReportCode)
					end
				end
				
				return ReportMomentFunction(p1.feedItemId, "IntellectualProperty"):andThen(function(Result)
					-- upvalues: p1 (upval), UseDispatchResult (upval), CloseCentralOverlayFunction (upval), showConfirmation (copy)
					local ReportCode = Result.reportCode
					showConfirmation(ReportCode)
					return Result
				end, function()
					-- upvalues: p1 (upval), UseDispatchResult (upval), CloseCentralOverlayFunction (upval), showConfirmation (copy)
					showConfirmation(nil)
				end)
			end
			
			UseDispatchResult(OpenDynamicAbuseReportFunction({
				abuseVector = AbuseVector.MomentsFeed,
				targetId = p1.feedItemId,
				onSubmit = function()
					-- upvalues: Flag (ref), p1 (copy)
					if not Flag then
						p1.onSubmit()
					end
				end,
				onClose = function()
					-- upvalues: p1 (copy), UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
					p1.onClose()
					UseDispatchResult(CloseCentralOverlayFunction())
				end,
				onCustomSubmit = if FFlagAbuseReportSubmissionTargetV4 then nil else function(p2)
					-- upvalues: submitMomentsIp (copy)
					if p2.endpoint == "moments-ip" then
						return submitMomentsIp(p2)
					else
						return nil
					end
				end,
				clientActionHandlers = if FFlagAbuseReportSubmissionTargetV4 then { ["moments-ip"] = submitMomentsIp } else nil
			}))
		end
	end, {
		UseDispatchResult,
		if FFlagMomentsServeEDPVideos then UseNavigationResult else false
	})
	local UseResult2 = if FFlagEnableMomentsCommentReporting then ReactModule.useCallback(function(p1)
		-- upvalues: UseDispatchResult (copy), OpenDynamicAbuseReportFunction (upval), AbuseVector (upval), CloseCentralOverlayFunction (upval)
		UseDispatchResult(OpenDynamicAbuseReportFunction({
			abuseVector = AbuseVector.MomentComment,
			attributes = {
				targetId = p1.commentId,
				channelId = p1.channelId,
				reportedUserId = p1.reportedUserId
			},
			analyticsTargetId = p1.commentId,
			onClose = function()
				-- upvalues: UseDispatchResult (upval), CloseCentralOverlayFunction (upval)
				UseDispatchResult(CloseCentralOverlayFunction())
			end
		}))
	end, { UseDispatchResult }) else nil
	local UseOpenBlockingModalModuleResult = if FFlagEnableMomentsCommentBlocking then UseOpenBlockingModalModule(UseNavigationResult) else nil
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseSignalStateResult = if FFlagProfileMomentsFeedAboveSplitPane then UseSignalStateFunction(SplitPaneStore.getStore().getIsSplitPaneActive) else false
	
	return ReactModule.createElement(View, {
		Size = if UseSignalStateResult then UDim2.fromScale(1, 1) else UDim2.fromOffset(UseScreenSizeResult.X, UseScreenSizeResult.Y),
		backgroundStyle = if FFlagProfileRenderAvatarMoments then { Transparency = 1 } else nil,
		tag = { ["bg-surface-0"] = not FFlagProfileRenderAvatarMoments }
	}, {
		Presentation = ReactModule.createElement(MomentsImmersivePresentation, {
			sessionSource = "profile",
			feedKind = ImmersiveFeedKind.User,
			targetUserId = TargetUserId,
			initialIndex = InitialIndex,
			initialMomentId = InitialMomentId,
			onBack = UseResult,
			openMomentsFeedReport = UseResult1,
			openMomentCommentReport = UseResult2,
			openBlockUser = UseOpenBlockingModalModuleResult
		})
	})
end