local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local GameInviteAnalyticsManagerModule = require(GameInvite.analytics.GameInviteAnalyticsManager)
local _ = require(GameInvite.Stores.createVipServerFriendsAllowedStore)
local GetVipServerFriendsAllowedStoreModule = require(GameInvite.Stores.getVipServerFriendsAllowedStore)
local DataStatus = DataHydrationModule.DataStatus

local function _(p1, Action_type, Private_server_id, Is_friends_allowed)
	-- upvalues: GameInviteAnalyticsManagerModule (copy)
	GameInviteAnalyticsManagerModule:sendGameInviteModalEvent(p1, {
		action_type = Action_type,
		private_server_id = Private_server_id,
		is_friends_allowed = Is_friends_allowed
	})
end

return function(p1)
	-- upvalues: GetVipServerFriendsAllowedStoreModule (copy), ReactModule (copy), SignalsReactModule (copy), DataStatus (copy), GameInviteAnalyticsManagerModule (copy), NewResult (copy)
	local VipServerFriendsAllowedStoreModule = GetVipServerFriendsAllowedStoreModule(false)
	local VipServerId = p1.vipServerId
	local Trigger = p1.trigger
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: VipServerFriendsAllowedStoreModule (copy), VipServerId (copy)
		return VipServerFriendsAllowedStoreModule.getAndFetchFriendsAllowed(VipServerId)
	end, { VipServerFriendsAllowedStoreModule, VipServerId })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(UseMemoResult.status)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(true)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy)
		return function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = false
		end
	end, {})
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult1 (copy), DataStatus (upval), UseRefResult1 (copy), Trigger (copy), GameInviteAnalyticsManagerModule (upval), VipServerId (copy), UseSignalStateResult (copy)
		if UseSignalStateResult1 == DataStatus.Ready and not UseRefResult1.current then
			UseRefResult1.current = true
			GameInviteAnalyticsManagerModule:sendGameInviteModalEvent(Trigger, {
				action_type = GameInviteAnalyticsManagerModule.ActionType.FriendsAllowedToggleShown,
				private_server_id = VipServerId,
				is_friends_allowed = UseSignalStateResult ~= nil and UseSignalStateResult.friendsAllowed
			})
			
			return
		end
	end, {
		UseSignalStateResult1,
		UseSignalStateResult,
		Trigger,
		VipServerId
	})
	local UseResult = ReactModule.useCallback(function(Is_friends_allowed)
		-- upvalues: Trigger (copy), GameInviteAnalyticsManagerModule (upval), VipServerId (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), VipServerFriendsAllowedStoreModule (copy), NewResult (upval), UseRefResult (copy)
		GameInviteAnalyticsManagerModule:sendGameInviteModalEvent(Trigger, {
			action_type = GameInviteAnalyticsManagerModule.ActionType.FriendsAllowedToggleClicked,
			private_server_id = VipServerId,
			is_friends_allowed = Is_friends_allowed
		})
		UseStateResult2(true)
		UseStateResult2_1(false)
		VipServerFriendsAllowedStoreModule.setFriendsAllowed(VipServerId, Is_friends_allowed):catch(function(Err)
			-- upvalues: NewResult (upval), UseRefResult (upval), UseStateResult2_1 (upval)
			NewResult:warning(`Failed to update friendsAllowed: {Err.errorMessage or Err}`)
			
			if UseRefResult.current then
				UseStateResult2_1(true)
			end
		end):finally(function()
			-- upvalues: UseRefResult (upval), UseStateResult2 (upval)
			if UseRefResult.current then
				UseStateResult2(false)
			end
		end)
	end, { VipServerFriendsAllowedStoreModule, VipServerId, Trigger })
	local IsUseSignalStateResultMatch = UseSignalStateResult1 == DataStatus.Failed
	local OnHeightChangedFunction = p1.onHeightChanged
	ReactModule.useEffect(function()
		-- upvalues: IsUseSignalStateResultMatch (copy), OnHeightChangedFunction (copy)
		if IsUseSignalStateResultMatch then
			OnHeightChangedFunction(0)
		end
	end, { IsUseSignalStateResultMatch, OnHeightChangedFunction })
	
	return if IsUseSignalStateResultMatch then nil else {
		layoutOrder = p1.layoutOrder,
		isChecked = UseSignalStateResult ~= nil and UseSignalStateResult.friendsAllowed,
		isDisabled = UseSignalStateResult1 ~= DataStatus.Ready or UseStateResult,
		hasSaveFailed = UseStateResult1,
		onActivated = UseResult,
		onHeightChanged = OnHeightChangedFunction
	}
end