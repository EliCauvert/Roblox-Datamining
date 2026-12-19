local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local _ = DiscoveryAnalytics.Parent

return function(List, p1)
	-- upvalues: DiscoveryAnalytics (copy)
	local CalculateRowPositionFieldsModule = require(DiscoveryAnalytics.calculateRowPositionFields)
	local ItemsPerRow: number = p1.itemsPerRow
	local StartRow = p1.startRow
	local IsIsGridTiles = p1.isGridTiles == true
	local IsItemsPerRowAbove: boolean = ItemsPerRow ~= nil and ItemsPerRow > 0
	local t = {}
	
	local function _(Key, p2)
		-- upvalues: t (copy)
		local Entry = t[Key]
		
		if not Entry then
			Entry = {}
			t[Key] = Entry
		end
		table.insert(Entry, p2)
	end
	
	local BlankIndices = {}
	local List1 = {}
	local t1 = {}
	local HasSponsoredContent = false
	local ImpressionsCount = 0
	
	for _, value in List do
		local Index = value.index
		local Item = value.item
		
		if Item.isBlank then
			table.insert(BlankIndices, Index)
			continue
		end
		ImpressionsCount += 1
		local UiIndex = Item.uiIndex or Index
		local PlaceId = Item.placeId
		local RootPlaceIds = t.rootPlaceIds
		
		if not RootPlaceIds then
			RootPlaceIds = {}
			t.rootPlaceIds = RootPlaceIds
		end
		table.insert(RootPlaceIds, PlaceId)
		local AbsPositions = t.absPositions
		
		if not AbsPositions then
			AbsPositions = {}
			t.absPositions = AbsPositions
		end
		table.insert(AbsPositions, Index)
		local UniverseId = Item.universeId
		local UniverseIds = t.universeIds
		
		if not UniverseIds then
			UniverseIds = {}
			t.universeIds = UniverseIds
		end
		table.insert(UniverseIds, UniverseId)
		local TopicContentsIndex = Item.topicContentsIndex or Index
		local TopicDataPositions = t.topicDataPositions
		
		if not TopicDataPositions then
			TopicDataPositions = {}
			t.topicDataPositions = TopicDataPositions
		end
		table.insert(TopicDataPositions, TopicContentsIndex)
		HasSponsoredContent = HasSponsoredContent or Item.isSponsored
		local v1: number = if Item.isSponsored then 1 else 0
		local AdFlags = t.adFlags
		
		if not AdFlags then
			AdFlags = {}
			t.adFlags = AdFlags
		end
		table.insert(AdFlags, v1)
		local AdId = Item.adId
		local AdIds = t.adIds
		
		if not AdIds then
			AdIds = {}
			t.adIds = AdIds
		end
		table.insert(AdIds, AdId)
		local TileType = Item.tileType
		local TileTypes = t.tileTypes
		
		if not TileTypes then
			TileTypes = {}
			t.tileTypes = TileTypes
		end
		table.insert(TileTypes, TileType)
		
		if IsItemsPerRowAbove then
			local RowPositionFieldsModule = CalculateRowPositionFieldsModule(UiIndex, ItemsPerRow, StartRow)
			local RowInSort = RowPositionFieldsModule.rowInSort
			local Rows = t.rows
			
			if not Rows then
				Rows = {}
				t.rows = Rows
			end
			table.insert(Rows, RowInSort)
			
			if StartRow then
				local RowOnPage = RowPositionFieldsModule.rowOnPage
				local RowsOnPage = t.rowsOnPage
				
				if not RowsOnPage then
					RowsOnPage = {}
					t.rowsOnPage = RowsOnPage
				end
				table.insert(RowsOnPage, RowOnPage)
				local PositionInRow = RowPositionFieldsModule.positionInRow
				local PositionsInRows = t.positionsInRows
				
				if not PositionsInRows then
					PositionsInRows = {}
					t.positionsInRows = PositionsInRows
				end
				table.insert(PositionsInRows, PositionInRow)
			end
		elseif StartRow then
			local RowsOnPage = t.rowsOnPage
			
			if not RowsOnPage then
				RowsOnPage = {}
				t.rowsOnPage = RowsOnPage
			end
			table.insert(RowsOnPage, StartRow)
			local PositionsInRows = t.positionsInRows
			
			if not PositionsInRows then
				PositionsInRows = {}
				t.positionsInRows = PositionsInRows
			end
			table.insert(PositionsInRows, UiIndex)
		end
		local TileBadgeContext = Item.tileBadgeContext or "0"
		local TileBadgeContexts = t.tileBadgeContexts
		
		if not TileBadgeContexts then
			TileBadgeContexts = {}
			t.tileBadgeContexts = TileBadgeContexts
		end
		table.insert(TileBadgeContexts, TileBadgeContext)
		
		if IsIsGridTiles then
			local ThumbnailAssetId = Item.thumbnailAssetId
			local ThumbnailAssetIds = t.thumbnailAssetIds
			
			if not ThumbnailAssetIds then
				ThumbnailAssetIds = {}
				t.thumbnailAssetIds = ThumbnailAssetIds
			end
			table.insert(ThumbnailAssetIds, ThumbnailAssetId)
			local ThumbnailListId = Item.thumbnailListId
			local ThumbnailListIds = t.thumbnailListIds
			
			if not ThumbnailListIds then
				ThumbnailListIds = {}
				t.thumbnailListIds = ThumbnailListIds
			end
			table.insert(ThumbnailListIds, ThumbnailListId)
			local VideoAssetId = Item.videoAssetId
			local VideoThumbnailAssetIds = t.videoThumbnailAssetIds
			
			if not VideoThumbnailAssetIds then
				VideoThumbnailAssetIds = {}
				t.videoThumbnailAssetIds = VideoThumbnailAssetIds
			end
			table.insert(VideoThumbnailAssetIds, VideoAssetId)
			local v2: string = if Item.videoIsMoment then "1" else "0"
			local VideoIsMomentArr = t.videoIsMoment_arr
			
			if not VideoIsMomentArr then
				VideoIsMomentArr = {}
				t.videoIsMoment_arr = VideoIsMomentArr
			end
			table.insert(VideoIsMomentArr, v2)
			local FooterTextLiteral = Item.footerTextLiteral
			local FooterTextLiterals = t.footerTextLiterals
			
			if not FooterTextLiterals then
				FooterTextLiterals = {}
				t.footerTextLiterals = FooterTextLiterals
			end
			table.insert(FooterTextLiterals, FooterTextLiteral)
			local FooterLocalizationKey = Item.footerLocalizationKey
			local FooterLocalizationKeys = t.footerLocalizationKeys
			
			if not FooterLocalizationKeys then
				FooterLocalizationKeys = {}
				t.footerLocalizationKeys = FooterLocalizationKeys
			end
			table.insert(FooterLocalizationKeys, FooterLocalizationKey)
		end
		local AnalyticsData = Item.analyticsData
		
		if AnalyticsData then
			for i in AnalyticsData do
				t1[i] = true
			end
		end
		table.insert(List1, AnalyticsData or {})
	end
	if not HasSponsoredContent then
		t.adFlags = nil
		t.adIds = nil
	end
	if t1.videoIsMoment then
		t.videoIsMoment_arr = nil
	end
	local EventFields = {
		rootPlaceIds = "",
		absPositions = "",
		topicDataPositions = "",
		universeIds = ""
	}
	
	for i1, value1 in t do
		EventFields[i1] = table.concat(value1, ",")
	end
	EventFields.hasSponsoredContent = HasSponsoredContent
	local AnalyticsData = {}
	local Flag = false
	
	for i2 in t1 do
		Flag = true
		local List2 = {}
		
		for _, value2 in List1 do
			table.insert(List2, value2[i2] or "0")
		end
		AnalyticsData[`{i2}_arr`] = table.concat(List2, ",")
	end
	local SortAnalyticsData = p1.sortAnalyticsData or {}
	for i3, value3 in SortAnalyticsData do
		Flag = true
		AnalyticsData[i3] = value3
	end
	if Flag then
		EventFields.analyticsData = AnalyticsData
	end
	local Fields = p1.fields or {}
	for i4, field in Fields do
		if field ~= nil then
			EventFields[i4] = field
		end
	end
	local MobileAdvertisingId = p1.mobileAdvertisingId
	
	if MobileAdvertisingId and MobileAdvertisingId ~= "" then
		EventFields.mobileAdvertisingId = MobileAdvertisingId
	end
	return {
		eventFields = EventFields,
		impressionsCount = ImpressionsCount,
		blankIndices = BlankIndices
	}
end