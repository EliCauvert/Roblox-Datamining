-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local TelemetryService = game:GetService("TelemetryService")
local _ = require(script:FindFirstAncestor("GameCollections").Parent.DiscoveryTypes)
local StandardizedFields = {
	Enum.TelemetryStandardizedField.AddOsInfo,
	Enum.TelemetryStandardizedField.AddSessionInfo
}
local Data = {
	eventName = "TileSkipped",
	description = "This is fired when a tile render gets skipped.",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("TileSkippedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 1, 16 }
}
local Data1 = {
	eventName = "TilePlaced",
	description = "This is fired when a tile position has been determined.",
	backends = { "EventIngest", "Points" },
	throttlingPercentage = game:DefineFastInt("TilePlacedTelemetryThrottleHundredthsPercent", 0),
	lastUpdated = { 26, 1, 16 }
}

return {
	logTileSkipped = function(AdId, UniverseId, TileType, PageContext, NumColumns, NumRows, OriginalFeedIndex, SortIndex, TopicId)
		-- upvalues: TelemetryService (copy), Data (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data, {
			standardizedFields = StandardizedFields,
			customFields = {
				adId = AdId,
				universeId = UniverseId,
				tileType = TileType,
				pageContext = PageContext,
				numColumns = NumColumns,
				numRows = NumRows,
				originalFeedIndex = OriginalFeedIndex,
				sortIndex = SortIndex,
				topicId = TopicId
			}
		})
	end,
	logTilePlaced = function(AdId, UniverseId, TileType, PageContext, NumColumns, NumRows, OriginalFeedIndex, FinalFeedIndex, SortIndex, TopicId, TotalFilledColumns)
		-- upvalues: TelemetryService (copy), Data1 (copy), StandardizedFields (copy)
		TelemetryService:LogEvent(Data1, {
			standardizedFields = StandardizedFields,
			customFields = {
				adId = AdId,
				universeId = UniverseId,
				tileType = TileType,
				pageContext = PageContext,
				numColumns = NumColumns,
				numRows = NumRows,
				originalFeedIndex = OriginalFeedIndex,
				finalFeedIndex = FinalFeedIndex,
				sortIndex = SortIndex,
				topicId = TopicId,
				totalFilledColumns = TotalFilledColumns
			}
		})
	end
}