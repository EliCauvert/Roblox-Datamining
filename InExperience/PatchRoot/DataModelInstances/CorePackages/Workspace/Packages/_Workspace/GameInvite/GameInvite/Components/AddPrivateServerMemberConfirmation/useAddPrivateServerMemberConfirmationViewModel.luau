local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local InputHandlersModule = require(Parent.InputHandlers)
local _ = require(Parent.ReactFocusNavigation)
local UserProfilesModule = require(Parent.UserProfiles)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local GameInviteAnalyticsManagerModule = require(GameInvite.analytics.GameInviteAnalyticsManager)
local _ = require(GameInvite.Stores.createVipServerFriendsAllowedStore)
local GetVipServerFriendsAllowedStoreModule = require(GameInvite.Stores.getVipServerFriendsAllowedStore)
local FFlagGameInviteInExpGamepadNavigationModule = require(GameInvite.Flags.FFlagGameInviteInExpGamepadNavigation)
local NavigateBack = FocusNavigationUtilsModule.FocusNavigationEventNameEnum.NavigateBack

return function(p1)
	-- upvalues: GetVipServerFriendsAllowedStoreModule (copy), ReactModule (copy), GameInviteAnalyticsManagerModule (copy), UserProfilesModule (copy), NewResult (copy), FFlagGameInviteInExpGamepadNavigationModule (copy), NavigateBack (copy), InputHandlersModule (copy)
	local VipServerFriendsAllowedStoreModule = GetVipServerFriendsAllowedStoreModule(false)
	local VipServerId = p1.vipServerId
	local UserId = p1.userId
	local OnAdded = p1.onAdded
	local OnCloseFunction = p1.onClose
	local RowNum = p1.rowNum
	local Trigger = p1.trigger
	local UseResult = ReactModule.useCallback(function(Action_type)
		-- upvalues: GameInviteAnalyticsManagerModule (upval), Trigger (copy), VipServerId (copy), UserId (copy), RowNum (copy)
		GameInviteAnalyticsManagerModule:sendGameInviteModalEvent(Trigger, {
			action_type = Action_type,
			private_server_id = VipServerId,
			recipient_user_id = UserId,
			recipient_row_number = RowNum
		})
	end, { Trigger, VipServerId, UserId, RowNum })
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { UserId },
		query = UserProfilesModule.Queries.userProfilesCombinedNameAndUsernameByUserIds
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult1 (copy)
		return function()
			-- upvalues: UseRefResult1 (upval)
			UseRefResult1.current = false
		end
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseResult (copy), GameInviteAnalyticsManagerModule (upval), UseStateResult2 (copy), UseStateResult2_1 (copy), VipServerFriendsAllowedStoreModule (copy), VipServerId (copy), UserId (copy), OnAdded (copy), NewResult (upval), UseRefResult1 (copy)
		if not UseRefResult.current then
			UseRefResult.current = true
			UseResult(GameInviteAnalyticsManagerModule.ActionType.AddMemberConfirmed)
			UseStateResult2(true)
			UseStateResult2_1(false)
			VipServerFriendsAllowedStoreModule.addMember(VipServerId, (tonumber(UserId))):andThen(OnAdded, function(p2)
				-- upvalues: NewResult (upval), UseRefResult (upval), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
				NewResult:warning(`Failed to add VIP server member: {p2.errorMessage or p2}`)
				UseRefResult.current = false
				
				if UseRefResult1.current then
					UseStateResult2_1(true)
					UseStateResult2(false)
				end
			end)
			
			return
		end
	end, {
		VipServerFriendsAllowedStoreModule,
		VipServerId,
		UserId,
		OnAdded,
		UseResult
	})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseResult (copy), GameInviteAnalyticsManagerModule (upval), OnCloseFunction (copy)
		if not UseRefResult.current then
			UseResult(GameInviteAnalyticsManagerModule.ActionType.AddMemberCancelled)
			OnCloseFunction()
		end
	end, { OnCloseFunction, UseResult })
	local UseMemoResult = if FFlagGameInviteInExpGamepadNavigationModule then ReactModule.useMemo(function()
		-- upvalues: NavigateBack (upval), InputHandlersModule (upval), UseResult2 (copy)
		return {
			[NavigateBack] = {
				handler = InputHandlersModule.onRelease(function(p2)
					-- upvalues: UseResult2 (upval)
					UseResult2()
					p2:cancel()
				end)
			}
		}
	end, { UseResult2 }) else nil
	local UseRefResult2 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseUserProfilesFetchResult (copy), UseRefResult2 (copy), UseResult (copy), GameInviteAnalyticsManagerModule (upval)
		if not UseUserProfilesFetchResult.loading and not UseRefResult2.current then
			UseRefResult2.current = true
			UseResult(GameInviteAnalyticsManagerModule.ActionType.AddMemberConfirmShown)
			
			return
		end
	end, { UseUserProfilesFetchResult.loading, UseResult })
	
	return if UseUserProfilesFetchResult.loading then nil else {
		displayName = if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, UserId) else nil,
		isAdding = UseStateResult,
		hasAddFailed = UseStateResult1,
		onConfirm = UseResult1,
		onCancel = UseResult2,
		focusEventHandlers = UseMemoResult
	}
end