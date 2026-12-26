-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local TelemetryService = game:GetService("TelemetryService")
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require(script:FindFirstAncestor("SponsoredTilesTelemetry").Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local List = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
} else nil
local T = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then {} else nil
local Config = {
	eventName = "OneByTwoTileActivated",
	description = "Counter for OneByTwoTileActivated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 8, 5 }
}
local Config1 = {
	eventName = "OneByTwoTileCtaActivated",
	description = "Counter for OneByTwoTileCtaActivated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 8, 5 }
}
local Config2 = {
	eventName = "OneByTwoTileGameJoinInitiated",
	description = "Counter for OneByTwoTileGameJoinInitiated events.",
	backends = { "RobloxTelemetryCounter" },
	lastUpdated = { 26, 8, 5 }
}
local Data = {
	eventName = "OneByTwoTileVideoLoaded",
	description = "Fired when OneByTwoTile VideoDisplay LoadAsync succeeds.",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("LuaAppOneByTwoTileVideoLoadedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 8, 26 }
}

local function makeFunnelConfig(EventName, Description)
	return {
		throttlingPercentage = 10000,
		links = "https://roblox.atlassian.net/browse/ADS-11511",
		eventName = EventName,
		backends = { "EventIngest", "Points" },
		lastUpdated = { 26, 9, 21 },
		description = Description
	}
end

local OneByTwoTileResponseReceived = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then makeFunnelConfig("OneByTwoTileResponseReceived", "Fired when an omni-recommendations response contains a OneByTwoTile.") else nil
local OneByTwoTilePlaced = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then makeFunnelConfig("OneByTwoTilePlaced", "Fired when a OneByTwoTile is placed into a grid.") else nil
local OneByTwoTileSkipped = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then makeFunnelConfig("OneByTwoTileSkipped", "Fired when a OneByTwoTile cannot be placed into any grid.") else nil
local OneByTwoTileRendered = if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then makeFunnelConfig("OneByTwoTileRendered", "Fired when a OneByTwoTile component mounts.") else nil

local function logFunnelEvent(Config, CustomFields)
	-- upvalues: T (copy), TelemetryService (copy), List (copy)
	local Text: string = `{Config.eventName}:{CustomFields.oneByTwoTileFlowId}`
	
	if not T[Text] then
		T[Text] = true
		TelemetryService:LogEvent(Config, { standardizedFields = List, customFields = CustomFields })
	end
end

return {
	CtaType = { GameJoin = "GameJoin", Clickout = "Clickout" },
	logOneByTwoTileActivated = function()
		-- upvalues: TelemetryService (copy), Config (copy)
		TelemetryService:LogCounter(Config, {}, 1)
	end,
	logOneByTwoTileCtaActivated = function(CtaType)
		-- upvalues: TelemetryService (copy), Config1 (copy)
		TelemetryService:LogCounter(Config1, { customFields = { CtaType = CtaType } }, 1)
	end,
	logOneByTwoTileGameJoinInitiated = function()
		-- upvalues: TelemetryService (copy), Config2 (copy)
		TelemetryService:LogCounter(Config2, {}, 1)
	end,
	logOneByTwoTileVideoLoaded = function(VideoLengthSec, LoadDurationSec, NativeAdData)
		-- upvalues: TelemetryService (copy), Data (copy)
		TelemetryService:LogEvent(Data, {
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddOsInfo,
				Enum.TelemetryStandardizedField.AddSessionInfo
			},
			customFields = {
				videoLengthSec = VideoLengthSec,
				loadDurationSec = LoadDurationSec,
				nativeAdData = NativeAdData
			}
		})
	end,
	logOneByTwoTileResponseReceived = function(CustomFields)
		-- upvalues: OneByTwoTileResponseReceived (copy), T (copy), TelemetryService (copy), List (copy)
		local Text: string = `{OneByTwoTileResponseReceived.eventName}:{CustomFields.oneByTwoTileFlowId}`
		
		if not T[Text] then
			T[Text] = true
			TelemetryService:LogEvent(OneByTwoTileResponseReceived, { standardizedFields = List, customFields = CustomFields })
		end
	end,
	logOneByTwoTilePlaced = function(CustomFields)
		-- upvalues: OneByTwoTilePlaced (copy), T (copy), TelemetryService (copy), List (copy)
		local Text: string = `{OneByTwoTilePlaced.eventName}:{CustomFields.oneByTwoTileFlowId}`
		
		if not T[Text] then
			T[Text] = true
			TelemetryService:LogEvent(OneByTwoTilePlaced, { standardizedFields = List, customFields = CustomFields })
		end
	end,
	logOneByTwoTileSkipped = function(CustomFields)
		-- upvalues: OneByTwoTileSkipped (copy), T (copy), TelemetryService (copy), List (copy)
		local Text: string = `{OneByTwoTileSkipped.eventName}:{CustomFields.oneByTwoTileFlowId}`
		
		if not T[Text] then
			T[Text] = true
			TelemetryService:LogEvent(OneByTwoTileSkipped, { standardizedFields = List, customFields = CustomFields })
		end
	end,
	logOneByTwoTileRendered = function(CustomFields)
		-- upvalues: OneByTwoTileRendered (copy), T (copy), TelemetryService (copy), List (copy)
		local Text: string = `{OneByTwoTileRendered.eventName}:{CustomFields.oneByTwoTileFlowId}`
		
		if not T[Text] then
			T[Text] = true
			TelemetryService:LogEvent(OneByTwoTileRendered, { standardizedFields = List, customFields = CustomFields })
		end
	end
}