-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local EditProfileBackgroundModule = require(Parent.EditProfileBackground)
local RefreshProfilePlatformUserInfoModule = require(ProfilePlatform.Networking.refreshProfilePlatformUserInfo)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local DefaultAnalyticsService = require(Parent.SocialLuaAnalytics).Analytics.DefaultAnalyticsService
local Analytics = require(Parent.EditProfileBackground).Analytics

return function(_)
	-- upvalues: UseDispatchFunction (copy), UseLocalUserIdFunction (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), ReactModule (copy), RefreshProfilePlatformUserInfoModule (copy), Analytics (copy), DefaultAnalyticsService (copy), EditProfileBackgroundModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.ProfileBackground)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseDispatchResult (copy), RefreshProfilePlatformUserInfoModule (upval), UseLocalUserIdResult (copy)
		UseDispatchResult(RefreshProfilePlatformUserInfoModule((tostring(UseLocalUserIdResult))))
	end)
	
	return ReactModule.createElement(Analytics.Context.Provider, {
		value = {
			fireAnalyticsEvent = Analytics.setupFireAnalyticsEvents({
				analytics = {
					EventStream = DefaultAnalyticsService.EventStream,
					Telemetry = DefaultAnalyticsService.Telemetry
				},
				infoForAllEvents = { uid = tostring(UseLocalUserIdResult) }
			})
		}
	}, {
		ReactModule.createElement(EditProfileBackgroundModule.EditProfileBackgroundPage, {
			onBackgroundChanged = UseResult,
			profileBackgroundData = UseProfileJsonComponentModuleResult
		})
	})
end