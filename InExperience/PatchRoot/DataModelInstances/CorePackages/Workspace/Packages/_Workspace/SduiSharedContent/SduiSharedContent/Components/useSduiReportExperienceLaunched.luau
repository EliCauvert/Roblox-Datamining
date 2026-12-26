-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SduiCoreSystem)
local SduiReportGamePlayIntentModule = require(script.Parent.sduiReportGamePlayIntent)
local HoverTileCoordinator = require(Parent.GameTile).HoverTileCoordinator
local FFlagSduiResetHoverOnExperienceLaunch = require(Parent.SharedFlags).FFlagSduiResetHoverOnExperienceLaunch

return function(SduiContext, AnalyticsContext, UniverseId, PlaceId, RootPlaceId, AppliedFilters, LaunchData)
	-- upvalues: ReactModule (copy), FFlagSduiResetHoverOnExperienceLaunch (copy), HoverTileCoordinator (copy), SduiReportGamePlayIntentModule (copy)
	return ReactModule.useCallback(function(ActionType)
		-- upvalues: FFlagSduiResetHoverOnExperienceLaunch (upval), HoverTileCoordinator (upval), SduiReportGamePlayIntentModule (upval), SduiContext (copy), AnalyticsContext (copy), UniverseId (copy), PlaceId (copy), RootPlaceId (copy), AppliedFilters (copy), LaunchData (copy)
		if FFlagSduiResetHoverOnExperienceLaunch then
			HoverTileCoordinator.default:reset()
		end
		SduiReportGamePlayIntentModule({
			sduiContext = SduiContext,
			analyticsContext = AnalyticsContext,
			universeId = UniverseId,
			placeId = PlaceId,
			rootPlaceId = RootPlaceId,
			appliedFilters = AppliedFilters,
			launchData = LaunchData,
			actionType = ActionType
		})
	end, {
		SduiContext.dependencies.eventIngest, AnalyticsContext, UniverseId, PlaceId,
		RootPlaceId, AppliedFilters, LaunchData,
		SduiContext.dependencies.sessionService, SduiContext
	})
end