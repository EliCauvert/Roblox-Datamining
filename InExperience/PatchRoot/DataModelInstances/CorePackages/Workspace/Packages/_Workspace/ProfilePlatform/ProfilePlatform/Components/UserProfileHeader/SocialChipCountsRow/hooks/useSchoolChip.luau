-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local LocalizationModule = require(Parent.Localization)
local NavigationModule = require(Parent.Navigation)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(ProfilePlatform.Common.Types)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local UseNavigationFunction = NavigationModule.useNavigation
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Contexts = SocialLuaAnalyticsModule.Analytics.Enums.Contexts

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseProfileJsonComponentModule (copy), EnumsModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), ReactModule (copy), EventNamesModule (copy), AppPage (copy), Contexts (copy)
	local UseNavigationResult = UseNavigationFunction()
	local School = UseProfileJsonComponentModule(EnumsModule.Components.UserProfileHeader).school
	local UseLocalizationResult = UseLocalizationFunction({ classmates = TextKeysModule.Classmates })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: School (copy), UseLocalizationResult (copy)
		return if if School then School.isSameSchool else nil then UseLocalizationResult.classmates else nil
	end, { School, UseLocalizationResult })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), EventNamesModule (upval), UseNavigationResult (copy), AppPage (upval), Contexts (upval)
		p1.fireAnalyticsEvent(EventNamesModule.SchoolButton)
		UseNavigationResult.navigate(AppPage.Schools, { extraProps = { source = Contexts.PlayerProfile } })
	end, { p1, UseNavigationResult })
	
	return ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), UseResult (copy)
		return if UseMemoResult == nil then nil else {
			layoutOrder = 0,
			isDisabled = false,
			text = UseMemoResult,
			onActivated = UseResult
		}
	end, { UseMemoResult, UseResult })
end