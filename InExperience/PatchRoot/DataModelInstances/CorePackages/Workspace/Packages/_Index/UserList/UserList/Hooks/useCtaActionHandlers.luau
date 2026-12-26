-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local GuiService = game:GetService("GuiService")
local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local RoactUtilsModule = require(Parent.RoactUtils)
local LocalizationModule = require(Parent.Localization)
local SocialCommonModule = require(Parent.SocialCommon)
local EnumsModule = require(UserList.Common.Enums)
local EnteredChatFromEntryPointFunction = SocialCommonModule.Actions.EnteredChatFromEntryPoint
local FFlagUserListCtaAnalyticsEnabled = require(Parent.SharedFlags).FFlagUserListCtaAnalyticsEnabled
local FFlagUserListCanonicalCtaAnalyticsModule = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local ReportCtaActivatedModule = require(UserList.Analytics.reportCtaActivated)
local FFlagUserListRowViewCtaModule = require(UserList.Flags.FFlagUserListRowViewCta)
local UseEntitySelectionHandlerModule = require(UserList.Hooks.useEntitySelectionHandler)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local ButtonTypes = EnumsModule.ButtonTypes
local TextKeysModule = require(UserList.Common.TextKeys)
local _ = require(UserList.Common.Types)
local FriendingActionsModule = require(UserList.Cta.friendingActions)
local UseFriendingHandlersModule = require(UserList.Hooks.useFriendingHandlers)
local FFlagUserListClientRowProps = require(Parent.SharedFlags).FFlagUserListClientRowProps
local SetCurrentToastMessageFunction = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local NotificationTypeList = GuiService:GetNotificationTypeList()

return function(p1)
	-- upvalues: UseDispatchFunction (copy), ReactModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), FFlagUserListCtaAnalyticsEnabled (copy), FFlagUserRowCtaAnalytics (copy), FFlagUserListCanonicalCtaAnalyticsModule (copy), FFlagUserListRowViewCtaModule (copy), UseEntitySelectionHandlerModule (copy), FFlagUserListClientRowProps (copy), SetCurrentToastMessageFunction (copy), FriendingActionsModule (copy), UseFriendingHandlersModule (copy), ButtonTypes (copy), ReportCtaActivatedModule (copy), EnteredChatFromEntryPointFunction (copy), GuiService (copy), NotificationTypeList (copy), EnumsModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseRefResult = ReactModule.useRef({})
	local UseLocalizationResult = UseLocalizationFunction({
		friendRequestSent = TextKeysModule.FriendRequestSent,
		friendAdded = TextKeysModule.FriendAdded,
		invalidTargetUserError = TextKeysModule.InvalidTargetUserError,
		alreadyFriendError = TextKeysModule.AlreadyFriendError,
		maxFriendsError = TextKeysModule.MaxFriendsError,
		invalidNicknameError = TextKeysModule.InvalidNicknameError,
		unauthorizedError = TextKeysModule.UnauthorizedError,
		userBannedError = TextKeysModule.UserBannedError,
		userBlockedError = TextKeysModule.UserBlockedError,
		userNotPassedCaptchaError = TextKeysModule.UserNotPassedCaptchaError,
		tooManyRequestsError = TextKeysModule.TooManyRequestsError,
		defaultFriendingError = TextKeysModule.DefaultFriendingError
	})
	local FriendshipOriginSourceType = if p1 then p1.friendshipOriginSourceType else nil
	local ChatEntryPoint = if p1 then p1.chatEntryPoint else nil
	local OnCtaActivated = if FFlagUserListCtaAnalyticsEnabled and not FFlagUserRowCtaAnalytics and p1 then p1.onCtaActivated else nil
	local Analytics = if FFlagUserListCanonicalCtaAnalyticsModule and p1 then p1.analytics else nil
	local UseEntitySelectionHandlerModuleResult = if FFlagUserListRowViewCtaModule then UseEntitySelectionHandlerModule(nil, (ReactModule.useMemo(function()
		-- upvalues: FriendshipOriginSourceType (copy)
		return { friendshipOriginSourceType = FriendshipOriginSourceType }
	end, { FriendshipOriginSourceType or false }))) else nil
	local UseFriendingHandlersModuleResult = if FFlagUserListClientRowProps then UseFriendingHandlersModule({
		showToast = ReactModule.useCallback(function(ToastMessage, p2)
			-- upvalues: UseDispatchResult (copy), SetCurrentToastMessageFunction (upval), FriendingActionsModule (upval)
			UseDispatchResult(SetCurrentToastMessageFunction({
				isLocalized = true,
				toastMessage = ToastMessage,
				toastIcon = if p2 then nil else FriendingActionsModule.FRIEND_ADD_ICON
			}))
		end, { UseDispatchResult }),
		friendshipOriginSourceType = FriendshipOriginSourceType
	}) else nil
	
	return ReactModule.useMemo(function()
		-- upvalues: ButtonTypes (upval), FFlagUserListCtaAnalyticsEnabled (upval), OnCtaActivated (ref), FFlagUserListCanonicalCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportCtaActivatedModule (upval), Analytics (ref), ChatEntryPoint (copy), UseDispatchResult (copy), EnteredChatFromEntryPointFunction (upval), GuiService (upval), NotificationTypeList (upval), UseRefResult (copy), FFlagUserListClientRowProps (upval), UseFriendingHandlersModuleResult (ref), FriendingActionsModule (upval), FriendshipOriginSourceType (copy), UseLocalizationResult (copy), FFlagUserListRowViewCtaModule (upval), UseEntitySelectionHandlerModuleResult (ref), EnumsModule (upval)
		return {
			[ButtonTypes.Chat] = function(UserId, p2)
				-- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), OnCtaActivated (upval), ButtonTypes (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportCtaActivatedModule (upval), Analytics (upval), ChatEntryPoint (upval), UseDispatchResult (upval), EnteredChatFromEntryPointFunction (upval), GuiService (upval), NotificationTypeList (upval)
				if FFlagUserListCtaAnalyticsEnabled and OnCtaActivated ~= nil then
					OnCtaActivated({ buttonType = ButtonTypes.Chat, userId = UserId })
				end
				if FFlagUserListCanonicalCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
					ReportCtaActivatedModule(Analytics, ButtonTypes.Chat, UserId, p2)
				end
				if ChatEntryPoint ~= nil then
					UseDispatchResult(EnteredChatFromEntryPointFunction(ChatEntryPoint))
				end
				GuiService:BroadcastNotification(UserId, NotificationTypeList.LAUNCH_CONVERSATION)
			end,
			[ButtonTypes.Add] = function(TargetUserId, p2)
				-- upvalues: UseRefResult (upval), FFlagUserListCtaAnalyticsEnabled (upval), OnCtaActivated (upval), ButtonTypes (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportCtaActivatedModule (upval), Analytics (upval), FFlagUserListClientRowProps (upval), UseFriendingHandlersModuleResult (upval), FriendingActionsModule (upval), UseDispatchResult (upval), FriendshipOriginSourceType (upval), UseLocalizationResult (upval)
				if UseRefResult.current[TargetUserId] then return end
				UseRefResult.current[TargetUserId] = true
				
				if FFlagUserListCtaAnalyticsEnabled and OnCtaActivated ~= nil then
					OnCtaActivated({ buttonType = ButtonTypes.Add, userId = TargetUserId })
				end
				if FFlagUserListCanonicalCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
					ReportCtaActivatedModule(Analytics, ButtonTypes.Add, TargetUserId, p2)
				end
				if FFlagUserListClientRowProps then
					UseFriendingHandlersModuleResult[ButtonTypes.Add](TargetUserId, function()
						-- upvalues: FriendingActionsModule (upval), TargetUserId (copy)
						FriendingActionsModule.refreshCTA(TargetUserId)
					end):finally(function()
						-- upvalues: UseRefResult (upval), TargetUserId (copy)
						UseRefResult.current[TargetUserId] = nil
					end)
				else
					FriendingActionsModule.executeAddFriend({
						dispatch = UseDispatchResult,
						targetUserId = TargetUserId,
						friendshipOriginSourceType = FriendshipOriginSourceType,
						localized = UseLocalizationResult
					}):finally(function()
						-- upvalues: UseRefResult (upval), TargetUserId (copy)
						UseRefResult.current[TargetUserId] = nil
					end)
				end
			end,
			[ButtonTypes.Accept] = function(TargetUserId, p2)
				-- upvalues: UseRefResult (upval), FFlagUserListCtaAnalyticsEnabled (upval), OnCtaActivated (upval), ButtonTypes (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportCtaActivatedModule (upval), Analytics (upval), FFlagUserListClientRowProps (upval), UseFriendingHandlersModuleResult (upval), FriendingActionsModule (upval), UseDispatchResult (upval), UseLocalizationResult (upval)
				if UseRefResult.current[TargetUserId] then return end
				UseRefResult.current[TargetUserId] = true
				
				if FFlagUserListCtaAnalyticsEnabled and OnCtaActivated ~= nil then
					OnCtaActivated({ buttonType = ButtonTypes.Accept, userId = TargetUserId })
				end
				if FFlagUserListCanonicalCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
					ReportCtaActivatedModule(Analytics, ButtonTypes.Accept, TargetUserId, p2)
				end
				if FFlagUserListClientRowProps then
					UseFriendingHandlersModuleResult[ButtonTypes.Accept](TargetUserId, function()
						-- upvalues: FriendingActionsModule (upval), TargetUserId (copy)
						FriendingActionsModule.refreshCTA(TargetUserId)
					end):finally(function()
						-- upvalues: UseRefResult (upval), TargetUserId (copy)
						UseRefResult.current[TargetUserId] = nil
					end)
				else
					FriendingActionsModule.executeAcceptFriendRequest({
						dispatch = UseDispatchResult,
						targetUserId = TargetUserId,
						localized = UseLocalizationResult
					}):finally(function()
						-- upvalues: UseRefResult (upval), TargetUserId (copy)
						UseRefResult.current[TargetUserId] = nil
					end)
				end
			end,
			[ButtonTypes.Dismiss] = function(TargetUserId, p2)
				-- upvalues: UseRefResult (upval), FFlagUserListCtaAnalyticsEnabled (upval), OnCtaActivated (upval), ButtonTypes (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportCtaActivatedModule (upval), Analytics (upval), FFlagUserListClientRowProps (upval), UseFriendingHandlersModuleResult (upval), FriendingActionsModule (upval), UseDispatchResult (upval), UseLocalizationResult (upval)
				if UseRefResult.current[TargetUserId] then return end
				UseRefResult.current[TargetUserId] = true
				
				if FFlagUserListCtaAnalyticsEnabled and OnCtaActivated ~= nil then
					OnCtaActivated({ buttonType = ButtonTypes.Dismiss, userId = TargetUserId })
				end
				if FFlagUserListCanonicalCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
					ReportCtaActivatedModule(Analytics, ButtonTypes.Dismiss, TargetUserId, p2)
				end
				if FFlagUserListClientRowProps then
					UseFriendingHandlersModuleResult[ButtonTypes.Dismiss](TargetUserId, function()
						-- upvalues: FriendingActionsModule (upval), TargetUserId (copy)
						FriendingActionsModule.refreshCTA(TargetUserId)
					end):finally(function()
						-- upvalues: UseRefResult (upval), TargetUserId (copy)
						UseRefResult.current[TargetUserId] = nil
					end)
				else
					FriendingActionsModule.executeDeclineFriendRequest({
						dispatch = UseDispatchResult,
						targetUserId = TargetUserId,
						localized = UseLocalizationResult
					}):finally(function()
						-- upvalues: UseRefResult (upval), TargetUserId (copy)
						UseRefResult.current[TargetUserId] = nil
					end)
				end
			end,
			[ButtonTypes.View] = if FFlagUserListRowViewCtaModule then function(UserId, p2)
				-- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), OnCtaActivated (upval), ButtonTypes (upval), FFlagUserListCanonicalCtaAnalyticsModule (upval), FFlagUserRowCtaAnalytics (upval), ReportCtaActivatedModule (upval), Analytics (upval), UseEntitySelectionHandlerModuleResult (upval), EnumsModule (upval)
				if FFlagUserListCtaAnalyticsEnabled and OnCtaActivated ~= nil then
					OnCtaActivated({ buttonType = ButtonTypes.View, userId = UserId })
				end
				if FFlagUserListCanonicalCtaAnalyticsModule and not FFlagUserRowCtaAnalytics then
					ReportCtaActivatedModule(Analytics, ButtonTypes.View, UserId, p2)
				end
				UseEntitySelectionHandlerModuleResult(UserId, EnumsModule.EntityType.User)
			end else nil
		}
	end, {
		UseDispatchResult, UseLocalizationResult, FriendshipOriginSourceType,
		OnCtaActivated, ChatEntryPoint, Analytics,
		UseEntitySelectionHandlerModuleResult, UseFriendingHandlersModuleResult
	})
end