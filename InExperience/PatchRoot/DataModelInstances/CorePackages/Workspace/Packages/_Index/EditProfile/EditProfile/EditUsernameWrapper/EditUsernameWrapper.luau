-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local EditProfile = script:FindFirstAncestor("EditProfile")
local HttpService = game:GetService("HttpService")
local Parent = EditProfile.Parent
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local JavascriptHybrid = require(EditProfile.Common.Constants).JavascriptHybrid
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UserProfilesModule = require(Parent.UserProfiles)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local TextKeysModule = require(EditProfile.Common.TextKeys)
local AnalyticsModule = require(EditProfile.Analytics)
local EventNames = AnalyticsModule.EventNames
local UseAnalyticsFunction = AnalyticsModule.useAnalytics

return RoactNavigationModule.withNavigation(function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), UserProfilesModule (copy), FFlagUserProfilePlatformProfile (copy), UseLocalizationFunction (copy), TextKeysModule (copy), UseAnalyticsFunction (copy), JavascriptHybrid (copy), EventNames (copy), ReactModule (copy), UrlBuilder (copy), HttpService (copy)
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { (UseLocalUserIdFunction()) },
		query = if FFlagUserProfilePlatformProfile then UserProfilesModule.Queries.userProfilesBasicNamesByUserIds else UserProfilesModule.Queries.userProfilesAllNamesByUserIds
	})
	local UseLocalizationResult = UseLocalizationFunction({ updated = TextKeysModule.UsernameUpdated })
	local UseAnalyticsResult = UseAnalyticsFunction()
	
	local function getFeatureStringFromHybridEvent(p2) --[[ Line: 44 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: JavascriptHybrid (upval)
		return if p2.moduleID == JavascriptHybrid.Module.Navigation and p2.functionName == JavascriptHybrid.Function.navigateToFeature and p2.params and p2.params.params then p2.params.params.feature else nil
	end
	
	local function isCloseEditUsername(p2): boolean --[[ Line: 69 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: JavascriptHybrid (upval), getFeatureStringFromHybridEvent (copy)
		return getFeatureStringFromHybridEvent(p2) == JavascriptHybrid.Feature.CloseUpdateUsernameModal
	end
	
	local function isCompletedEditUsername(p2): boolean --[[ Line: 74 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: JavascriptHybrid (upval), getFeatureStringFromHybridEvent (copy)
		return getFeatureStringFromHybridEvent(p2) == JavascriptHybrid.Feature.UpdateUsernameModalSuccess
	end
	
	local function updateUsername() --[[ Line: 79 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: UseUserProfilesFetchResult (copy), UseAnalyticsResult (copy), EventNames (upval)
		UseUserProfilesFetchResult.refetch()
		UseAnalyticsResult.fireAnalyticsEvent(EventNames.UsernameSaved)
	end
	
	return ReactModule.createElement(p1.BrowserWrapperComponent, {
		isVisible = true,
		webViewVisible = true,
		modal = false,
		isGenericWebview = true,
		url = UrlBuilder.static.settings.account() .. "?changeusername",
		javaScriptCallback = function(Input)
			-- upvalues: HttpService (upval), JavascriptHybrid (upval), UseUserProfilesFetchResult (copy), UseAnalyticsResult (copy), EventNames (upval), p1 (copy), UseLocalizationResult (copy), updateUsername (copy), getFeatureStringFromHybridEvent (copy), isCompletedEditUsername (copy), isCloseEditUsername (copy)
			local Data = HttpService:JSONDecode(Input)
			
			if isCompletedEditUsername(Data) then
				updateUsername()
				
				if p1.onUsernameChanged then
					p1.onUsernameChanged()
				end
				p1.navigation.goBack()
				p1.showToast(UseLocalizationResult.updated)
			elseif isCloseEditUsername(Data) then
				p1.navigation.goBack()
			end
		end
	})
end)