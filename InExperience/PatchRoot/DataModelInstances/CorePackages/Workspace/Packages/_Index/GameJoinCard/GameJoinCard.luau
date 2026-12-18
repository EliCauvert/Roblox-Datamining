local AnalyticsConstantsModule = require(script.Analytics.AnalyticsConstants)
local UseJoinCardSurfaceModule = require(script.Hooks.useJoinCardSurface)
local _ = require(script.Components.Actions.Types)
local FFlagSocialCarouselBuildPresence = require(script.Parent.SharedFlags).FFlagSocialCarouselBuildPresence

return {
	Analytics = {
		AnalyticsConstants = AnalyticsConstantsModule,
		Constants = AnalyticsConstantsModule,
		useGameJoinCardAnalytics = require(script.Analytics.useGameJoinCardAnalytics),
		useAgeCheckUpsellAnalytics = require(script.Analytics.useAgeCheckUpsellAnalytics)
	},
	BuildJoinCardPopover = if FFlagSocialCarouselBuildPresence then require(script.Components.BuildJoinCard.BuildJoinCardPopoverContainer) else nil,
	BuildJoinCardSheet = if FFlagSocialCarouselBuildPresence then require(script.Components.BuildJoinCard.BuildJoinCardSheetContainer) else nil,
	DesktopGameJoinCard = require(script.Components.DesktopGameJoinCard.DesktopGameJoinCard),
	DesktopGameJoinCardContainer = require(script.Components.DesktopGameJoinCard.DesktopGameJoinCardContainer),
	GamepadJoinFocusBehavior = require(script.Components.DesktopGameJoinCard.GamepadJoinFocusBehavior),
	getInExperienceGameJoinCard = function()
		return require(script.Components.InExperienceGameJoinCard.InExperienceGameJoinCard)
	end,
	useGameJoinCardNavigation = require(script.Components.DesktopGameJoinCard.useGameJoinCardNavigation),
	JoinCardSurface = require(script.Enums.JoinCardSurface),
	resolveJoinCardSurface = UseJoinCardSurfaceModule.resolveJoinCardSurface,
	useJoinCardSurface = UseJoinCardSurfaceModule.useJoinCardSurface,
	usePlayerNameWithPlatform = require(script.Hooks.usePlayerNameWithPlatform),
	useJoinUserActions = require(script.Hooks.useJoinUserActions),
	usePrefetchInGameFriendsMedia = require(script.Hooks.usePrefetchInGameFriendsMedia),
	MobileGameJoinCard = require(script.Components.MobileGameJoinCard),
	MobileGameJoinCardView = require(script.Components.MobileGameJoinCard.MobileGameJoinCard),
	Telemetry = {
		GameJoinCardTelemetry = require(script.Telemetry.GameJoinCardTelemetry),
		GameJoinCardTTI = require(script.Telemetry.GameJoinCardTTI)
	},
	["jest.config"] = script["jest.config"]
}