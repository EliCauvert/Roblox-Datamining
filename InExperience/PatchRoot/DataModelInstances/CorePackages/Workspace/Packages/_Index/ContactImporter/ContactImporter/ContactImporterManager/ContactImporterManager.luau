-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script.Parent.Parent
local AppStorageService = game:GetService("AppStorageService")
local MessageBusService = game:GetService("MessageBusService")
local Parent1 = Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local ReactModule = require(Parent1.React)
local DashModule = require(Parent1.Dash)
local RobloxAppHooksModule = require(Parent1.RobloxAppHooks)
local SocialCommonModule = require(Parent1.SocialCommon)
local SocialLuaAnalyticsModule = require(Parent1.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalyticsModule.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService
local EventTypes = SocialLuaAnalyticsModule.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalyticsModule.Analytics.Enums.Contexts
local UseFetchContactImporterInfoOnceFunction = require(Parent.Utils).useFetchContactImporterInfoOnce
local UseAutoSyncContactsFunction = require(Parent.Utils).useAutoSyncContacts
local UserIdExistsFunction = SocialCommonModule.Utils.userIdExists
local PermissionsProtocol = require(Parent1.PermissionsProtocol).PermissionsProtocol
local UserProfilesModule = require(Parent1.UserProfiles)
local UseLocalUserIdFunction = RobloxAppHooksModule.useLocalUserId
local UniversalAppPolicy = DependenciesModule.UniversalAppPolicy
local GetAppFeaturePoliciesFunction = require(Parent1.UniversalAppPolicy).getAppFeaturePolicies
local EarlierFetchTimeForFriendsCarouselV1 = game:DefineFastFlag("EarlierFetchTimeForFriendsCarousel_v1", false)
local PrefetchProfileNamesOnStartupV2 = game:DefineFastFlag("PrefetchProfileNamesOnStartup_v2", false)
local FFlagRegisterQRCodeKeyInEngine = require(Parent1.SharedFlags).FFlagRegisterQRCodeKeyInEngine
local UseSignalStateFunction = require(Parent1.SignalsReact).useSignalState
local GetResult = require(Parent1.DataHydration).Friends.FriendsStore.get()
local UnseenRequestsStore = require(Parent1.DataHydration.FriendsRequests).UnseenRequestsStore
local FriendsRecommendationsModule = require(Parent1.DataHydration.FriendsRecommendations)
local FriendsRecommendationsStore = FriendsRecommendationsModule.FriendsRecommendationsStore
local DataSource = FriendsRecommendationsModule.Enums.DataSource
local ProfileQrCodeCameraSettingsModalSeen: string = if FFlagRegisterQRCodeKeyInEngine then "ProfileQrCodeCameraSettingsModalSeen" else "ScreenshotEventTracking"
local RealtimeMessageId = MessageBusService:GetMessageId("Realtime", "appResume")
local GetResult1 = if PrefetchProfileNamesOnStartupV2 then UserProfilesModule.Stores.UserProfileStore.get() else nil
local EventStream = {
	ProfileQRCodeCameraSettingsModalSeen = {
		context = Contexts.ProfileQRCode,
		eventType = EventTypes.SettingsModalSeenSinceLastAppStart,
		formatRulesForAdditionalInfo = { cameraPermissionResponseStatus = DashModule.identity }
	}
}

return UniversalAppPolicy.connect(function(p1)
	return {
		isContactImporterPolicyEnabled = p1.getContactImporterEnabled()
	}
end)(function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), GetAppFeaturePoliciesFunction (copy), UseFetchContactImporterInfoOnceFunction (copy), EarlierFetchTimeForFriendsCarouselV1 (copy), ReactModule (copy), GetResult (copy), UseSignalStateFunction (copy), PrefetchProfileNamesOnStartupV2 (copy), UserIdExistsFunction (copy), GetResult1 (copy), FriendsRecommendationsStore (copy), DataSource (copy), UseAutoSyncContactsFunction (copy), UnseenRequestsStore (copy), MessageBusService (copy), RealtimeMessageId (copy), AnalyticsFactory (copy), EventStream (copy), DefaultAnalyticsService (copy), AppStorageService (copy), ProfileQrCodeCameraSettingsModalSeen (copy), PermissionsProtocol (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local IsContactImporterPolicyEnabled = p1.isContactImporterPolicyEnabled or GetAppFeaturePoliciesFunction().getContactImporterEnabled()
	UseFetchContactImporterInfoOnceFunction({ policyIsEnabled = IsContactImporterPolicyEnabled })
	local Friends = nil
	
	if EarlierFetchTimeForFriendsCarouselV1 then
		local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
			-- upvalues: GetResult (upval)
			return GetResult.GetAllFriends()
		end, {})))
		Friends = UseSignalStateResult and UseSignalStateResult.friends or nil
		ReactModule.useEffect(function()
			-- upvalues: GetResult (upval)
			GetResult.GetOnlineFriends()
		end, {})
	end
	if PrefetchProfileNamesOnStartupV2 then
		local Friends1 = Friends
		ReactModule.useEffect(function()
			-- upvalues: UserIdExistsFunction (upval), UseLocalUserIdResult (copy), Friends1 (copy), GetResult1 (upval)
			if UserIdExistsFunction(UseLocalUserIdResult) then
				local List = { (tostring(UseLocalUserIdResult)) }
				
				if Friends1 then
					for _, Value in Friends1 do
						if Value and Value.id then
							table.insert(List, (tostring(Value.id)))
						end
					end
				end
				GetResult1.fetchNamesByUserIds(List)
			end
		end, { UseLocalUserIdResult, Friends1 })
	end
	ReactModule.useEffect(function()
		-- upvalues: GetAppFeaturePoliciesFunction (upval), FriendsRecommendationsStore (upval), DataSource (upval)
		if GetAppFeaturePoliciesFunction().getSocialGraphSyncEnabled() then
			FriendsRecommendationsStore.get().getFriendsRecommendations(DataSource.HomepageFriendsCarousel)
		end
	end, { UseLocalUserIdResult })
	UseAutoSyncContactsFunction(IsContactImporterPolicyEnabled)
	ReactModule.useEffect(function()
		-- upvalues: UserIdExistsFunction (upval), UseLocalUserIdResult (copy), GetResult (upval)
		if UserIdExistsFunction(UseLocalUserIdResult) then
			GetResult.GetFriendsCountByUserId((tostring(UseLocalUserIdResult)))
		end
	end, { UseLocalUserIdResult })
	ReactModule.useEffect(function()
		-- upvalues: UserIdExistsFunction (upval), UseLocalUserIdResult (copy), UnseenRequestsStore (upval), MessageBusService (upval), RealtimeMessageId (upval)
		if UserIdExistsFunction(UseLocalUserIdResult) then
			UnseenRequestsStore.get().getUnseenRequestCount()
			local SubscribeResult = MessageBusService:Subscribe(RealtimeMessageId, function()
				-- upvalues: UnseenRequestsStore (upval)
				UnseenRequestsStore.get().refetchUnseenRequestCount()
			end, false, true)
			
			return function()
				-- upvalues: SubscribeResult (copy)
				SubscribeResult:Disconnect()
			end
		else
			return function() end
		end
	end, { UseLocalUserIdResult })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: AnalyticsFactory (upval), EventStream (upval), DefaultAnalyticsService (upval)
		return AnalyticsFactory.setUpAnalyticsFactory({
			eventLists = { EventStream = EventStream },
			analyticsImpl = { EventStream = DefaultAnalyticsService.EventStream }
		})()
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: AppStorageService (upval), ProfileQrCodeCameraSettingsModalSeen (upval), PermissionsProtocol (upval), UseMemoResult (copy)
		if AppStorageService:GetItem(ProfileQrCodeCameraSettingsModalSeen) == "true" then
			PermissionsProtocol.default:checkOrRequestPermissions({ PermissionsProtocol.Permissions.CAMERA_ACCESS }):andThen(function(Result)
				-- upvalues: UseMemoResult (upval)
				UseMemoResult.fireAnalyticsEvent("ProfileQRCodeCameraSettingsModalSeen", { cameraPermissionResponseStatus = Result })
			end)
			AppStorageService:SetItem(ProfileQrCodeCameraSettingsModalSeen, "false")
			AppStorageService:Flush()
		end
	end, { UseLocalUserIdResult, UseMemoResult })
	
	return nil
end)