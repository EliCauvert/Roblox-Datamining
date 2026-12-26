-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local GameCollectionItemTypes = require(Parent.DiscoveryTypes).GameCollectionItemTypes
local CalculateGridLayoutModule = require(GameCollections.calculateGridLayout)
local RenderEmphasisTileModule = require(GameCollections.renderEmphasisTile)
local SponsoredTilesModule = require(Parent.SponsoredTiles)
local RenderTwoByOneTile = SponsoredTilesModule.renderTwoByOneTile
local RenderOneByTwoTile = SponsoredTilesModule.renderOneByTwoTile
local RenderBlankTileModule = require(GameCollections.renderBlankTile)
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.React)
local GridLayoutTelemetryModule = require(GameCollections.GridLayoutTelemetry)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ApportioningDiagnosticTelemetry = require(Parent.DiscoveryUtils).ApportioningDiagnosticTelemetry
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlagsModule.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableNxMApportioningExtraLogging = SharedFlagsModule.FFlagLuaAppEnableNxMApportioningExtraLogging
local Map = {
	[GameCollectionItemTypes.GameCollectionItemType.EmphasisTile] = RenderEmphasisTileModule,
	[GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile] = RenderTwoByOneTile,
	[GameCollectionItemTypes.GameCollectionItemType.Blank] = RenderBlankTileModule
}

if FFlagLuaAppEnableNxMRoduxApportioning then
	Map[GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile] = RenderOneByTwoTile
end
local SpanForItemType = if FFlagLuaAppEnableNxMRoduxApportioning then GameCollectionItemTypes.SpanForItemType else nil

return {
	BuildCollectionEntries = function(List, ItemsPerRow, p1, p2, p3, PageContext, SortIndex, TopicId, Layout)
		-- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (copy), Map (copy), SpanForItemType (copy), FFlagLuaAppEnableNxMApportioningExtraLogging (copy), ApportioningDiagnosticTelemetry (copy), CalculateGridLayoutModule (copy), GridLayoutTelemetryModule (copy), DiscoveryEventErrorLogger (copy), GameCollectionItemTypes (copy), RenderBlankTileModule (copy), CryoModule (copy)
		local List1 = {}
		local v1 = nil
		local v2 = nil
		
		if FFlagLuaAppEnableNxMRoduxApportioning then
			local ComponentTypes = {}
			local T = {}
			
			for i, Value in List do
				if Value and Value.componentType then
					if Map[Value.componentType] then
						ComponentTypes[i] = Value.componentType
					end
					local SpanForItemTypeEntry = SpanForItemType[Value.componentType]
					
					if SpanForItemTypeEntry then
						T[i] = {
							colSpan = SpanForItemTypeEntry.colSpan,
							rowSpan = SpanForItemTypeEntry.rowSpan,
							alignmentType = Value.alignmentType,
							minRowPadding = tonumber(Value.minRowPadding) or 0
						}
					end
				end
			end
			v2 = ComponentTypes
			v1 = T
		else
			v2 = p2
			v1 = p1
		end
		local TotalCols = nil
		local Layout1 = nil
		local CountLayout = nil
		
		if FFlagLuaAppEnableNxMRoduxApportioning and Layout then
			Layout1 = Layout
			CountLayout = #Layout
		else
			if FFlagLuaAppEnableNxMApportioningExtraLogging and v1 then
				local SpanOverrideCount = 0
				local SpanOverrideOutOfRangeCount = 0
				local SpanOverrideMaxKey = 0
				
				for i, _ in v1 do
					SpanOverrideCount += 1
					
					if SpanOverrideMaxKey < i then
						SpanOverrideMaxKey = i
					end
					if #List < i then
						SpanOverrideOutOfRangeCount += 1
					end
				end
				if SpanOverrideOutOfRangeCount > 0 then
					ApportioningDiagnosticTelemetry.log("LegacySpanOverridesMismatch", {
						entriesCount = #List,
						itemsPerRow = ItemsPerRow,
						spanOverrideCount = SpanOverrideCount,
						spanOverrideOutOfRangeCount = SpanOverrideOutOfRangeCount,
						spanOverrideMaxKey = SpanOverrideMaxKey,
						pageContext = PageContext,
						sortIndex = SortIndex,
						topicId = TopicId,
						nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning
					})
				end
			end
			local GridLayoutModule = CalculateGridLayoutModule(#List, ItemsPerRow, v1)
			Layout1 = GridLayoutModule.layout
			CountLayout = GridLayoutModule.totalRows
			TotalCols = GridLayoutModule.totalCols
		end
		local T = {}
		local Config = if FFlagLuaAppEnableNxMApportioningExtraLogging then {
			realTileCount = 0,
			blankStaleCount = 0,
			blankShadowOrEmptyCount = 0
		} else nil
		for i = 1, CountLayout do
			for i1 = 1, ItemsPerRow do
				local LayoutEntry = Layout1[i] and Layout1[i][i1]
				
				if LayoutEntry and LayoutEntry > 0 then
					local GameCollectionItemTypeOverride = v2 and v2[LayoutEntry] or nil
					local Item = if FFlagLuaAppEnableNxMRoduxApportioning then List[LayoutEntry] else nil
					
					if GameCollectionItemTypeOverride then
						T[LayoutEntry] = true
						
						if FFlagLuaAppEnableNxMRoduxApportioning then
							GridLayoutTelemetryModule.logTilePlaced(Item and Item.adId, Item and Item.universeId, GameCollectionItemTypeOverride, PageContext, ItemsPerRow, CountLayout, LayoutEntry, #List1 + 1, SortIndex, TopicId, nil)
						else
							local Item1 = List[LayoutEntry]
							GridLayoutTelemetryModule.logTilePlaced(Item1 and Item1.adId, Item1 and Item1.universeId, GameCollectionItemTypeOverride, PageContext, ItemsPerRow, CountLayout, LayoutEntry, #List1 + 1, SortIndex, TopicId, TotalCols)
						end
					end
					if FFlagLuaAppEnableNxMRoduxApportioning and not Item then
						DiscoveryEventErrorLogger.reportError("GameCollectionItemBuilder_StaleLayoutEntry", "layout entryIndex points past end of entries", {
							entryIndex = LayoutEntry,
							entriesCount = #List,
							pageContext = PageContext,
							sortIndex = SortIndex,
							topicId = TopicId
						})
						table.insert(List1, {
							gameCollectionItemTypeOverride = GameCollectionItemTypes.GameCollectionItemType.Blank,
							customRenderFunction = RenderBlankTileModule
						})
						
						if FFlagLuaAppEnableNxMApportioningExtraLogging and Config then
							Config.blankStaleCount += 1
						end
					else
						table.insert(List1, CryoModule.Dictionary.join(if FFlagLuaAppEnableNxMRoduxApportioning then Item else List[LayoutEntry], {
							spanOverride = v1 and v1[LayoutEntry] or nil,
							gameCollectionItemTypeOverride = GameCollectionItemTypeOverride,
							tileType = GameCollectionItemTypeOverride or GameCollectionItemTypes.GameCollectionItemType.GameTile,
							showDescription = GameCollectionItemTypeOverride == GameCollectionItemTypes.GameCollectionItemType.EmphasisTile and p3 or nil,
							customRenderFunction = GameCollectionItemTypeOverride and Map[GameCollectionItemTypeOverride] or nil
						}))
						
						if FFlagLuaAppEnableNxMApportioningExtraLogging and Config then
							Config.realTileCount += 1
						end
					end
				else
					table.insert(List1, {
						gameCollectionItemTypeOverride = GameCollectionItemTypes.GameCollectionItemType.Blank,
						customRenderFunction = RenderBlankTileModule
					})
					
					if FFlagLuaAppEnableNxMApportioningExtraLogging and Config then
						Config.blankShadowOrEmptyCount += 1
					end
				end
			end
		end
		if FFlagLuaAppEnableNxMApportioningExtraLogging and Config then
			ApportioningDiagnosticTelemetry.log("DerivedEntriesComposed", {
				realTileCount = Config.realTileCount,
				blankStaleCount = Config.blankStaleCount,
				blankShadowOrEmptyCount = Config.blankShadowOrEmptyCount,
				entriesCount = #List,
				totalRows = CountLayout,
				totalCols = TotalCols,
				itemsPerRow = ItemsPerRow,
				pageContext = PageContext,
				sortIndex = SortIndex,
				topicId = TopicId,
				nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning
			})
		end
		if v2 then
			for i, Value in v2 do
				if not T[i] then
					local Item = List[i]
					GridLayoutTelemetryModule.logTileSkipped(Item and Item.adId, Item and Item.universeId, Value, PageContext, ItemsPerRow, CountLayout, i, SortIndex, TopicId)
				end
			end
		end
		return List1
	end
}