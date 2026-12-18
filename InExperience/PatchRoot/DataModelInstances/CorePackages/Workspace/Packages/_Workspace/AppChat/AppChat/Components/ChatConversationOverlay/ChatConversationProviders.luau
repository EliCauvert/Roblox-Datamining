local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local ReactModule = require(Parent.React)
local InteractionFeedbackModule = require(Parent.InteractionFeedback)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local AnalyticsProviderModule = require(AppChat.LegacyAnalytics.AnalyticsProvider)
local AppTelemetryLayerModule = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local ChatPlacementContextModule = require(AppChat.Contexts.ChatPlacementContext)
local HapticFeedbackConfig = require(AppChat.Utils.HapticFeedback).HapticFeedbackConfig
local UseRobloxLocaleModule = require(AppChat.Hooks.useRobloxLocale)

return function(p1)
	-- upvalues: UseLocalUserIdFunction (copy), UseRobloxLocaleModule (copy), RbxAnalyticsService (copy), ReactModule (copy), ChatPlacementContextModule (copy), InteractionFeedbackModule (copy), HapticFeedbackConfig (copy), AnalyticsProviderModule (copy), AppTelemetryLayerModule (copy)
	local UseLocalUserIdResult = UseLocalUserIdFunction()
	local UseRobloxLocaleModuleResult = UseRobloxLocaleModule()
	local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
	
	return ReactModule.createElement(InteractionFeedbackModule.InteractionFeedbackContext.Provider, { value = HapticFeedbackConfig }, {
		Analytics = ReactModule.createElement(AnalyticsProviderModule, {
			entryPoint = "ProfilePeekView",
			localUserId = UseLocalUserIdResult
		}, {
			telemetry = ReactModule.createElement(AppTelemetryLayerModule.Provider, {
				value = ReactModule.useMemo(function()
					-- upvalues: UseRobloxLocaleModuleResult (copy), UseLocalUserIdResult (copy), PlaySessionId (copy), ChatPlacementContextModule (upval)
					return {
						context = "platformChat",
						entryPoint = "ProfilePeekView",
						unfilteredThreadsEligibility = nil,
						currentSquadId = nil,
						locale = UseRobloxLocaleModuleResult,
						userId = UseLocalUserIdResult,
						playSessionId = PlaySessionId,
						placement = ChatPlacementContextModule.Enum.Unknown
					}
				end, {
					UseRobloxLocaleModuleResult,
					UseLocalUserIdResult,
					PlaySessionId
				})
			}, p1.children)
		})
	})
end