local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local GameDetailReferralAnalyticsModule = require(DiscoveryAnalytics.Events.GameDetailReferralAnalytics)
local GamesPageInteractionAnalyticsModule = require(DiscoveryAnalytics.Events.GamesPageInteractionAnalytics)
local config = {
	Home = "home",
	Games = "games",
	SearchPage = "gameSearch",
	GameDetail = "gameDetails",
	Chat = "chat",
	SongDetail = "songDetails",
	ChartsSortDetail = "games",
	HomeSortDetail = "home"
}

local function _(p1)
	-- upvalues: config (copy)
	local Entry = config[p1]
	
	return if Entry then Entry else p1
end

local _ = function() end

local function reportGameDetailReferralWithId(Pg, Pid, GameSetTypeId, GameSetTargetId, SortPos, Pos, Tis, p1, p2, UniverseId, NavigationUniverseId, AppliedFilters, p3, p4, PositionInRow, RowNumber, RowOnPage, HeroUnitId, LoadSource, TileType, SortSubId, AnalyticsData, p5)
	-- upvalues: Parent (copy), GameDetailReferralAnalyticsModule (copy)
	GameDetailReferralAnalyticsModule.logGameDetailReferral(Pg, {
		pg = Pg,
		tis = Tis,
		sortPos = SortPos,
		pid = Pid,
		ad = if p1 then "yes" else "no",
		nativeAdData = p2 or "",
		universeId = UniverseId,
		navigationUniverseId = NavigationUniverseId,
		pos = Pos,
		gameSetTypeId = GameSetTypeId,
		gameSetTargetId = GameSetTargetId,
		locale = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(false),
		appliedFilters = AppliedFilters,
		topicDataPosition = p3 or Pos,
		positionInRow = PositionInRow,
		rowNumber = RowNumber,
		rowOnPage = RowOnPage,
		heroUnitId = HeroUnitId,
		loadSource = LoadSource,
		tileType = TileType,
		sortSubId = SortSubId,
		analyticsData = AnalyticsData,
		seeAllFlag = p5 or 0
	}, p1, p4)
end

return table.freeze({
	reportOpenGameDetailWithId = function(Pid, GameSetTypeId, GameSetTargetId, SortPos, Pos, Tis, p1, p2, UniverseId, p3, NavigationUniverseId, AppliedFilters, p4, p5, PositionInRow, RowNumber, RowOnPage, HeroUnitId, LoadSource, TileType, SortSubId, AnalyticsData, p6)
		-- upvalues: reportGameDetailReferralWithId (copy), config (copy)
		local Entry = config[p3]
		reportGameDetailReferralWithId(if Entry then Entry else p3, Pid, GameSetTypeId, GameSetTargetId, SortPos, Pos, Tis, p1, p2 or "", UniverseId, NavigationUniverseId, AppliedFilters, p4, p5, PositionInRow, RowNumber, RowOnPage, HeroUnitId, LoadSource, TileType, SortSubId, AnalyticsData, p6)
	end,
	reportOpenGameDetailFromGameDetail = function(Pid, Pos, Tis, p1, p2, UniverseId, p3, RefId)
		-- upvalues: config (copy), GameDetailReferralAnalyticsModule (copy)
		local Entry = config[p3]
		local Entry1 = if Entry then Entry else p3
		GameDetailReferralAnalyticsModule.logGameDetailReferral(Entry1, {
			sortPos = 0,
			src = "recommended",
			pg = Entry1,
			pos = Pos,
			tis = Tis,
			refId = RefId,
			pid = Pid,
			ad = if p1 then "yes" else "no",
			nativeAdData = p2 or "",
			universeId = UniverseId
		})
	end,
	reportSeeAllWithId = GamesPageInteractionAnalyticsModule.logSeeAll,
	reportFilterChangeWithId = GamesPageInteractionAnalyticsModule.logFilterChange
})