-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local ReactModule = require(Parent.React)
local NavigationModule = require(Parent.Navigation)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local UserProfilesModule = require(Parent.UserProfiles)
local RobloxAppNavigationModule = require(Parent.RobloxAppNavigation)
local InitializeSocialExperienceJoinAnalyticsModule = require(SocialExperienceJoin.Analytics.initializeSocialExperienceJoinAnalytics)
local EventNamesModule = require(SocialExperienceJoin.Analytics.EventNames)
local UseNavigationFunction = NavigationModule.useNavigation
local UseNavigationPropsFunction = RobloxAppNavigationModule.useNavigationProps
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize
local UnableToJoinExperienceModalModule = require(script.Parent.UnableToJoinExperienceModal)

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseNavigationPropsFunction (copy), ReactModule (copy), InitializeSocialExperienceJoinAnalyticsModule (copy), UseScreenSizeFunction (copy), UserProfilesModule (copy), EventNamesModule (copy), UnableToJoinExperienceModalModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseNavigationPropsResult = UseNavigationPropsFunction(function(UniverseId, p2)
		return {
			universeId = UniverseId,
			userId = p2.userId,
			openGameDetailsPeekViewClosed = p2.openGameDetailsPeekViewClosed,
			analyticProps = p2.analyticProps
		}
	end)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: InitializeSocialExperienceJoinAnalyticsModule (upval), UseNavigationPropsResult (copy)
		return InitializeSocialExperienceJoinAnalyticsModule(UseNavigationPropsResult.analyticProps)
	end, { UseNavigationPropsResult.analyticProps })
	local UseScreenSizeResult = UseScreenSizeFunction()
	local UseUserProfilesFetchResult = UserProfilesModule.Hooks.useUserProfilesFetch({
		userIds = { UseNavigationPropsResult.userId },
		query = UserProfilesModule.Queries.userProfilesCombinedNameByUserIds
	})
	local CombinedNameFromId = if UseUserProfilesFetchResult.data then UserProfilesModule.Selectors.getCombinedNameFromId(UseUserProfilesFetchResult.data, UseNavigationPropsResult.userId) else ""
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy)
		UseNavigationResult.pop()
	end, { UseNavigationResult })
	
	return ReactModule.createElement(UnableToJoinExperienceModalModule, {
		cancel = ReactModule.useCallback(function()
			-- upvalues: UseMemoResult (copy), EventNamesModule (upval), UseNavigationPropsResult (copy), UseResult (copy)
			UseMemoResult.fireAnalyticsEvent(EventNamesModule.UnableToJoinCancel, {
				universeId = UseNavigationPropsResult.universeId,
				profileUserId = UseNavigationPropsResult.userId
			})
			UseResult()
		end, { UseResult }),
		openGameDetailsPeekView = ReactModule.useCallback(function()
			-- upvalues: UseMemoResult (copy), EventNamesModule (upval), UseNavigationPropsResult (copy), UseResult (copy), p1 (copy)
			UseMemoResult.fireAnalyticsEvent(EventNamesModule.UnableToJoinViewDetails, {
				universeId = UseNavigationPropsResult.universeId,
				profileUserId = UseNavigationPropsResult.userId
			})
			UseResult()
			p1.openGameDetailsPeekView(UseNavigationPropsResult.universeId, {
				mountAsFullView = true,
				showBackButton = true,
				onPeekViewClosed = UseNavigationPropsResult.openGameDetailsPeekViewClosed
			})
		end, {
			UseNavigationResult, UseNavigationPropsResult.universeId,
			UseNavigationPropsResult.userId,
			UseNavigationPropsResult.openGameDetailsPeekViewClosed,
			p1.openGameDetailsPeekView, UseResult
		}),
		screenSize = UseScreenSizeResult,
		userPrimaryName = CombinedNameFromId
	})
end