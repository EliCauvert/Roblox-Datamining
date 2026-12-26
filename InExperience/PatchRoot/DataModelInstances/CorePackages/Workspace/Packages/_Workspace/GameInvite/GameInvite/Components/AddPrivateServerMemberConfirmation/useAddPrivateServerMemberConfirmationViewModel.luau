-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local ReactModule = require(Parent.React)
local UserProfilesModule = require(Parent.UserProfiles)
local NewResult = require(Parent.Loggers).Logger:new(script.Name)
local _ = require(GameInvite.Stores.createVipServerFriendsAllowedStore)
local GetVipServerFriendsAllowedStoreModule = require(GameInvite.Stores.getVipServerFriendsAllowedStore)

return function(p1)
	-- upvalues: GetVipServerFriendsAllowedStoreModule (copy), UserProfilesModule (copy), ReactModule (copy), NewResult (copy)
	local VipServerFriendsAllowedStoreModule = GetVipServerFriendsAllowedStoreModule(false)
	local VipServerId = p1.vipServerId
	local UserId = p1.userId
	local OnAdded = p1.onAdded
	local OnCloseFunction = p1.onClose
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
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), VipServerFriendsAllowedStoreModule (copy), VipServerId (copy), UserId (copy), OnAdded (copy), NewResult (upval), UseRefResult1 (copy)
		if not UseRefResult.current then
			UseRefResult.current = true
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
		end
	end, {
		VipServerFriendsAllowedStoreModule,
		VipServerId,
		UserId,
		OnAdded
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), OnCloseFunction (copy)
		if not UseRefResult.current then
			OnCloseFunction()
		end
	end, { OnCloseFunction })
	
	return if UseUserProfilesFetchResult.loading then nil else {
		displayName = if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, UserId) else nil,
		isAdding = UseStateResult,
		hasAddFailed = UseStateResult1,
		onConfirm = UseResult,
		onCancel = UseResult1
	}
end