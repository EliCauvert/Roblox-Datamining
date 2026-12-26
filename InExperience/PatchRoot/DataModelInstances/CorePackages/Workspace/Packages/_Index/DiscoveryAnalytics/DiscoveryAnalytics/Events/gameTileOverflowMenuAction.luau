-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local TModule = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local GameTileOverflowMenuActionThrottleHundrethsPercent = game:DefineFastInt("GameTileOverflowMenuActionThrottleHundrethsPercent", 0)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlagsModule.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppGameTileDirectActionTelemetry = SharedFlagsModule.FFlagLuaAppGameTileDirectActionTelemetry
local FFlagSduiGameTileDirectAction = SharedFlagsModule.FFlagSduiGameTileDirectAction
local StrictInterfaceResult = TModule.strictInterface({
	universeId = TModule.string,
	sortId = TModule.optional(TModule.string),
	actionType = TModule.string,
	menuItem = TModule.optional(TModule.string),
	availableMenuItems = TModule.optional(TModule.string),
	contentType = if FFlagLuaAppEnableNxMRoduxApportioning then TModule.optional(TModule.string) else nil,
	isDirectAction = if FFlagLuaAppGameTileDirectActionTelemetry or FFlagSduiGameTileDirectAction then TModule.optional(TModule.boolean) else nil
})

return function(CustomFields, EventContext)
	-- upvalues: DiscoveryEventErrorLogger (copy), StrictInterfaceResult (copy), GameTileOverflowMenuActionThrottleHundrethsPercent (copy), TelemetryService (copy)
	if not EventContext then
		DiscoveryEventErrorLogger.reportError("GameTileOverflowMenuActionInvalidInterface", "event is missing context")
	end
	local StrictInterfaceResultResult, StrictInterfaceResultResult2 = StrictInterfaceResult(CustomFields)
	
	if not StrictInterfaceResultResult then
		DiscoveryEventErrorLogger.reportError("GameTileOverflowMenuActionInvalidInterface", StrictInterfaceResultResult2)
	end
	TelemetryService:LogEvent({
		eventName = "gameTileOverflowMenuAction",
		description = "User has taken an action with the Game Tile Overflow Menu",
		backends = { "EventIngest" },
		throttlingPercentage = GameTileOverflowMenuActionThrottleHundrethsPercent,
		lastUpdated = { 26, 9, 23 }
	}, {
		eventContext = EventContext,
		standardizedFields = { Enum.TelemetryStandardizedField.AddSessionInfo },
		customFields = CustomFields
	})
end