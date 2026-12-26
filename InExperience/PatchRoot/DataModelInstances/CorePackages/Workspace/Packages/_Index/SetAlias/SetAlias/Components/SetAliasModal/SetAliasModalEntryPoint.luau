-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent.Parent
local SocialLuaAnalyticsModule = require(Parent.Parent.SocialLuaAnalytics)
local DependenciesModule = require(Parent.dependencies)
local React = DependenciesModule.React
local UseLocalUserIdFunction = DependenciesModule.Hooks.useLocalUserId
local AnalyticsModule = require(Parent.Analytics)
local ConstantsModule = require(Parent.Common.Constants)
local DefaultAnalyticsService = SocialLuaAnalyticsModule.Analytics.DefaultAnalyticsService
local SetAliasModalContainerModule = require(script.Parent.SetAliasModalContainer)

return function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), React (copy), AnalyticsModule (copy), DefaultAnalyticsService (copy), ConstantsModule (copy), SetAliasModalContainerModule (copy)
	return React.createElement(AnalyticsModule.Context.Provider, {
		value = {
			fireAnalyticsEvent = AnalyticsModule.setupFireAnalyticsEvents({
				analytics = DefaultAnalyticsService,
				infoForAllEvents = {
					uid = UseLocalUserIdFunction(),
					origin = p1.navigation.getParam(ConstantsModule.ORIGIN)
				}
			})
		}
	}, { React.createElement(SetAliasModalContainerModule, p1) })
end