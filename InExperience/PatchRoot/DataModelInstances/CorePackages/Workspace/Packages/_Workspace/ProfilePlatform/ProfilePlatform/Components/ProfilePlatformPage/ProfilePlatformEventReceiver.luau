-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AppNotificationService = require(Parent.RoactServiceTags).AppNotificationService
local ConvertPresenceEnumModule = require(ProfilePlatform.Utils.convertPresenceEnum)
local PresenceType = require(ProfilePlatform.Rodux.Presence).Enums.PresenceType
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local RefreshProfilePlatformUserInfoModule = require(ProfilePlatform.Networking.refreshProfilePlatformUserInfo)
local RefreshProfilePlatformActionInfoModule = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local UseActionsComponentRequestModule = require(ProfilePlatform.Hooks.useActionsComponentRequest)
local FFlagProfilePlatformRefreshActionsRespectPoliciesModule = require(ProfilePlatform.Flags.FFlagProfilePlatformRefreshActionsRespectPolicies)
local RobloxEventReceiver = require(Parent.RealtimeDelivery).RobloxEventReceiver
local ReactModule = require(Parent.React)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local UseLocalUserIdFunction = RobloxAppHooksModule.useLocalUserId
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseRoactServiceFunction = RobloxAppHooksModule.useRoactService
local EnumsModule = require(ProfilePlatform.Common.Enums)
local UseGetPresenceByUserIdFunction = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local Flags = { skipFetch = true }

return function()
	-- upvalues: UseProfileWrapperContextModule (copy), UseRoactServiceFunction (copy), AppNotificationService (copy), ReactModule (copy), RobloxEventReceiver (copy), UseDispatchFunction (copy), UseLocalUserIdFunction (copy), FFlagProfilePlatformRefreshActionsRespectPoliciesModule (copy), UseActionsComponentRequestModule (copy), UseGetPresenceByUserIdFunction (copy), Flags (copy), ConvertPresenceEnumModule (copy), PresenceType (copy), EnumsModule (copy), RefreshProfilePlatformActionInfoModule (copy), RefreshProfilePlatformUserInfoModule (copy)
	local UseProfileWrapperContextModuleResult = UseProfileWrapperContextModule()
	local UseRoactServiceResult = UseRoactServiceFunction(AppNotificationService)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: RobloxEventReceiver (upval), UseRoactServiceResult (copy)
		return RobloxEventReceiver.new(UseRoactServiceResult)
	end, { UseRoactServiceResult })
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local ProfileId = UseProfileWrapperContextModuleResult.profileId
	local ProfileType = UseProfileWrapperContextModuleResult.profileType
	local UseActionsComponentRequestModuleResult = if FFlagProfilePlatformRefreshActionsRespectPoliciesModule then UseActionsComponentRequestModule() else nil
	local ConvertPresenceEnumModuleResult = nil
	local UseGetPresenceByUserIdResult = UseGetPresenceByUserIdFunction(ProfileId, Flags)
	ConvertPresenceEnumModuleResult = ConvertPresenceEnumModule(if UseGetPresenceByUserIdResult then UseGetPresenceByUserIdResult.userPresenceType else PresenceType.Offline, if UseGetPresenceByUserIdResult and UseGetPresenceByUserIdResult.universeId ~= "" then tonumber(UseGetPresenceByUserIdResult.universeId) else nil)
	local UseRefResult = ReactModule.useRef(ConvertPresenceEnumModuleResult)
	ReactModule.useEffect(function()
		-- upvalues: ProfileType (copy), EnumsModule (upval), UseRefResult (copy), ConvertPresenceEnumModuleResult (ref), UseDispatchResult (copy), RefreshProfilePlatformActionInfoModule (upval), ProfileId (copy), UseActionsComponentRequestModuleResult (copy)
		if ProfileType ~= EnumsModule.ProfileTypes.User then return end
		if UseRefResult.current ~= ConvertPresenceEnumModuleResult then
			if UseRefResult.current == EnumsModule.PresenceTypes.InGame or ConvertPresenceEnumModuleResult == EnumsModule.PresenceTypes.InGame then
				UseDispatchResult(RefreshProfilePlatformActionInfoModule(ProfileId, UseActionsComponentRequestModuleResult))
			end
			UseRefResult.current = ConvertPresenceEnumModuleResult
		end
	end, {
		ConvertPresenceEnumModuleResult,
		UseDispatchResult,
		ProfileId,
		ProfileType,
		if FFlagProfilePlatformRefreshActionsRespectPoliciesModule then UseActionsComponentRequestModuleResult else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: ProfileType (copy), EnumsModule (upval), UseMemoResult (copy), ProfileId (copy), UseDispatchResult (copy), RefreshProfilePlatformUserInfoModule (upval)
		if ProfileType ~= EnumsModule.ProfileTypes.User then return end
		local UserProfileNotifications = UseMemoResult:observeEvent("UserProfileNotifications", function(p1)
			-- upvalues: ProfileId (upval), EnumsModule (upval), UseDispatchResult (upval), RefreshProfilePlatformUserInfoModule (upval)
			local Text = tostring(p1.VieweeUserId)
			local Type = p1.Type
			
			if ProfileId == Text and (Type == EnumsModule.NameTypes.DisplayName or Type == EnumsModule.NameTypes.Alias or Type == EnumsModule.NameTypes.Username) then
				UseDispatchResult(RefreshProfilePlatformUserInfoModule(Text))
			end
		end)
		
		return function()
			-- upvalues: UserProfileNotifications (copy)
			UserProfileNotifications:disconnect()
		end
	end, { UseMemoResult, UseDispatchResult, ProfileId, ProfileType })
	ReactModule.useEffect(function()
		-- upvalues: ProfileType (copy), EnumsModule (upval), UseMemoResult (copy), UseLocalUserIdResult (copy), ProfileId (copy), UseDispatchResult (copy), RefreshProfilePlatformActionInfoModule (upval), UseActionsComponentRequestModuleResult (copy)
		if ProfileType ~= EnumsModule.ProfileTypes.User then return end
		local FriendshipNotifications = UseMemoResult:observeEvent("FriendshipNotifications", function(p1)
			-- upvalues: UseLocalUserIdResult (upval), ProfileId (upval), UseDispatchResult (upval), RefreshProfilePlatformActionInfoModule (upval), UseActionsComponentRequestModuleResult (upval)
			if ProfileId == (if tostring(UseLocalUserIdResult) == tostring(p1.EventArgs.UserId1) then tostring(p1.EventArgs.UserId2) else tostring(p1.EventArgs.UserId1)) then
				UseDispatchResult(RefreshProfilePlatformActionInfoModule(ProfileId, UseActionsComponentRequestModuleResult))
			end
		end)
		
		return function()
			-- upvalues: FriendshipNotifications (copy)
			FriendshipNotifications:disconnect()
		end
	end, {
		UseMemoResult, UseDispatchResult, ProfileId, UseLocalUserIdResult, ProfileType,
		if FFlagProfilePlatformRefreshActionsRespectPoliciesModule then UseActionsComponentRequestModuleResult else nil
	})
	ReactModule.useEffect(function()
		-- upvalues: ProfileType (copy), EnumsModule (upval), UseMemoResult (copy), UseLocalUserIdResult (copy), ProfileId (copy), UseDispatchResult (copy), RefreshProfilePlatformActionInfoModule (upval), UseActionsComponentRequestModuleResult (copy)
		if ProfileType ~= EnumsModule.ProfileTypes.User then return end
		local TrustedConnectionNotifications = UseMemoResult:observeEvent("TrustedConnectionNotifications", function(Mouse)
			-- upvalues: UseLocalUserIdResult (upval), ProfileId (upval), UseDispatchResult (upval), RefreshProfilePlatformActionInfoModule (upval), UseActionsComponentRequestModuleResult (upval)
			if ProfileId == (if tostring(UseLocalUserIdResult) == tostring(Mouse.Actor) then tostring(Mouse.Target) else tostring(Mouse.Actor)) then
				UseDispatchResult(RefreshProfilePlatformActionInfoModule(ProfileId, UseActionsComponentRequestModuleResult))
			end
		end)
		
		return function()
			-- upvalues: TrustedConnectionNotifications (copy)
			TrustedConnectionNotifications:disconnect()
		end
	end, {
		UseMemoResult, UseDispatchResult, ProfileId, UseLocalUserIdResult, ProfileType,
		if FFlagProfilePlatformRefreshActionsRespectPoliciesModule then UseActionsComponentRequestModuleResult else nil
	})
end