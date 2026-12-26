-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local DataHydrationModule = require(Parent.DataHydration)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local _ = require(GameInvite.Stores.createVipServerFriendsAllowedStore)
local GetVipServerFriendsAllowedStoreModule = require(GameInvite.Stores.getVipServerFriendsAllowedStore)
local DataStatus = DataHydrationModule.DataStatus

return function(p1)
	-- upvalues: GetVipServerFriendsAllowedStoreModule (copy), ReactModule (copy), SignalsReactModule (copy), NewResult (copy), DataStatus (copy)
	local VipServerFriendsAllowedStoreModule = GetVipServerFriendsAllowedStoreModule(false)
	local VipServerId = p1.vipServerId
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
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy), VipServerFriendsAllowedStoreModule (copy), VipServerId (copy), NewResult (upval), UseRefResult (copy)
		UseStateResult2(true)
		UseStateResult2_1(false)
		VipServerFriendsAllowedStoreModule.setFriendsAllowed(VipServerId, p2):catch(function(Err)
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
	end, { VipServerFriendsAllowedStoreModule, VipServerId })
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