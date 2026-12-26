-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local Players = game:GetService("Players")
local LocalizationService = game:GetService("LocalizationService")
local Context = require(DiscoveryAnalytics.Constants).Context
local ButtonClickModule = require(Parent.Analytics.buttonClick)
local GameDetailReferralModule = require(DiscoveryAnalytics.Events.gameDetailReferral)
local GamePlayIntentModule = require(DiscoveryAnalytics.Events.gamePlayIntent)
local JoinGameInPlacesListModule = require(DiscoveryAnalytics.Events.joinGameInPlacesList)
local OpenModalFromGameTileModule = require(DiscoveryAnalytics.Events.openModalFromGameTile)
local PeopleListInteractionV2Module = require(DiscoveryAnalytics.Events.peopleListInteractionV2)
local PeopleListViewGameDetailModule = require(DiscoveryAnalytics.Events.peopleListViewGameDetail)
local TouchSwipeModule = require(DiscoveryAnalytics.Events.touchSwipe)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppSessionizationModule = require(Parent.RobloxAppSessionization)
local SessionType = RobloxAppSessionizationModule.SessionType
local SetGamePlaySessionFunction = RobloxAppSessionizationModule.SetGamePlaySession
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagProfilePlatformFavoritesEnableGameDetailAnalytics = SharedFlagsModule.FFlagProfilePlatformFavoritesEnableGameDetailAnalytics
local FFlagProfilePlatformImproveGameDetailsAnalytics = SharedFlagsModule.FFlagProfilePlatformImproveGameDetailsAnalytics
local FFlagEnableTopSongsSort = SharedFlagsModule.FFlagEnableTopSongsSort
local FFlagLuaAppSduiHomePageSupport = SharedFlagsModule.FFlagLuaAppSduiHomePageSupport

return {
	get = function(p1, p2, p3)
		-- upvalues: AppPage (copy), FFlagEnableTopSongsSort (copy), FFlagLuaAppSduiHomePageSupport (copy), SetGamePlaySessionFunction (copy), SessionType (copy), LocalizationService (copy), GameDetailReferralModule (copy), FFlagProfilePlatformFavoritesEnableGameDetailAnalytics (copy), FFlagProfilePlatformImproveGameDetailsAnalytics (copy), PeopleListInteractionV2Module (copy), PeopleListViewGameDetailModule (copy), Players (copy), Context (copy), GamePlayIntentModule (copy), JoinGameInPlacesListModule (copy), OpenModalFromGameTileModule (copy), ButtonClickModule (copy), TouchSwipeModule (copy)
		local Map = {
			[AppPage.Home] = "home",
			[AppPage.Games] = "games",
			[AppPage.SearchPage] = "gameSearch",
			[AppPage.GameDetail] = "gameDetails",
			[AppPage.Chat] = "chat",
			[AppPage.SongDetail] = if FFlagEnableTopSongsSort then "songDetails" else nil,
			ChartsSortDetail = "games",
			HomeSortDetail = if FFlagLuaAppSduiHomePageSupport then "home" else nil
		}
		
		local function getPageName(Chat) --[[ Line: 49 | Recovered 10 calls inlined by the compiler ]]
			-- upvalues: Map (copy)
			local Entry = Map[Chat]
			
			return if Entry then Entry else Chat
		end
		
		local function startGameDetailSourceSession() --[[ Line: 58 | Recovered 7 calls inlined by the compiler ]]
			-- upvalues: SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval)
			SetGamePlaySessionFunction(p1, SessionType.StructuralIdentifier.GameDetailSource, false)
		end
		
		local function startGamePlayFromFriendsListSession() --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval)
			SetGamePlaySessionFunction(p1, SessionType.StructuralIdentifier.GamePlayFromFriendsList, true)
		end
		
		local function reportGameDetailReferralWithId(Pg, Pid, GameSetTypeId, GameSetTargetId, SortPos, Pos, Tis, IsAd, p4, UniverseId, NavigationUniverseId, AppliedFilters, p5, IsSdui, PositionInRow, RowNumber, RowOnPage, HeroUnitId, LoadSource, TileType, SortSubId, AnalyticsData, p6)
			-- upvalues: LocalizationService (upval), SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), GameDetailReferralModule (upval), p3 (copy), startGameDetailSourceSession (copy)
			local RobloxLocaleId = LocalizationService.RobloxLocaleId
			local p7 = p4 or ""
			startGameDetailSourceSession()
			GameDetailReferralModule(p3, Pg, {
				pg = Pg,
				tis = Tis,
				sortPos = SortPos,
				pid = Pid,
				ad = if IsAd then "yes" else "no",
				isAd = IsAd,
				nativeAdData = p7,
				universeId = UniverseId,
				navigationUniverseId = NavigationUniverseId,
				pos = Pos,
				gameSetTypeId = GameSetTypeId,
				gameSetTargetId = GameSetTargetId,
				locale = RobloxLocaleId,
				appliedFilters = AppliedFilters,
				topicDataPosition = p5 or Pos,
				isSdui = IsSdui,
				positionInRow = PositionInRow,
				rowNumber = RowNumber,
				rowOnPage = RowOnPage,
				heroUnitId = HeroUnitId,
				loadSource = LoadSource,
				tileType = TileType,
				sortSubId = SortSubId,
				analyticsData = AnalyticsData,
				seeAllFlag = p6 or 0
			})
		end
		
		local ReportMethods = {
			reportSeeAllWithId = function(p4, GameSetTargetId, p5)
				-- upvalues: p3 (copy)
				p3:setRBXEventStream("SeeAll", "gamesPageInteraction", {
					aType = "touch",
					aValue = tostring(p4),
					gameSetTargetId = GameSetTargetId,
					pos = tonumber(p5)
				})
			end,
			reportFilterChangeWithId = function(p4, GameSetTargetId, p5)
				-- upvalues: p3 (copy)
				p3:setRBXEventStream("SFMenu", "gamesPageInteraction", {
					aType = "touch",
					aValue = tostring(p4),
					gameSetTargetId = GameSetTargetId,
					pos = tonumber(p5)
				})
			end,
			reportOpenGameDetailWithId = function(Pid, GameSetTypeId, GameSetTargetId, SortPos, Pos, Tis, IsAd, p4, UniverseId, p5, NavigationUniverseId, AppliedFilters, p6, IsSdui, PositionInRow, RowNumber, RowOnPage, HeroUnitId, LoadSource, TileType, SortSubId, AnalyticsData, p7)
				-- upvalues: reportGameDetailReferralWithId (copy), Map (copy), getPageName (copy)
				reportGameDetailReferralWithId(getPageName(p5), Pid, GameSetTypeId, GameSetTargetId, SortPos, Pos, Tis, IsAd, p4 or "", UniverseId, NavigationUniverseId, AppliedFilters, p6, IsSdui, PositionInRow, RowNumber, RowOnPage, HeroUnitId, LoadSource, TileType, SortSubId, AnalyticsData, p7)
			end,
			reportOpenGameDetailFromGameDetail = function(Pid, Pos, Tis, p4, p5, UniverseId, p6, RefId)
				-- upvalues: Map (copy), GameDetailReferralModule (upval), p3 (copy), getPageName (copy)
				local PageName = getPageName(p6)
				GameDetailReferralModule(p3, PageName, {
					sortPos = 0,
					src = "recommended",
					pg = PageName,
					pos = Pos,
					tis = Tis,
					refId = RefId,
					pid = Pid,
					ad = if p4 then "yes" else "no",
					nativeAdData = p5 or "",
					universeId = UniverseId
				})
			end
		}
		
		if FFlagProfilePlatformFavoritesEnableGameDetailAnalytics then
			function ReportMethods.reportOpenGameDetailFromProfile(Pid, Pos, Tis, UniverseId, p4, SortPos, RowOnPage, p5)
				-- upvalues: Map (copy), SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), FFlagProfilePlatformImproveGameDetailsAnalytics (upval), GameDetailReferralModule (upval), p3 (copy), getPageName (copy), startGameDetailSourceSession (copy)
				local PageName = getPageName(p4)
				startGameDetailSourceSession()
				GameDetailReferralModule(p3, PageName, {
					ad = "no",
					friendId = if FFlagProfilePlatformImproveGameDetailsAnalytics then p5 else nil,
					pg = PageName,
					pid = Pid,
					pos = Pos,
					rowOnPage = RowOnPage,
					sortPos = SortPos,
					tis = Tis,
					universeId = UniverseId
				})
			end
		end
		if FFlagProfilePlatformImproveGameDetailsAnalytics then
			function ReportMethods.reportOpenGameDetailFromProfileContext(Pid, UniverseId, p4, FriendId, p5)
				-- upvalues: SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), Map (copy), GameDetailReferralModule (upval), p3 (copy), getPageName (copy), startGameDetailSourceSession (copy)
				startGameDetailSourceSession()
				GameDetailReferralModule(p3, p5, {
					ad = "no",
					friendId = FriendId,
					pg = getPageName(p4),
					pid = Pid,
					universeId = UniverseId
				})
			end
		end
		function ReportMethods.reportOpenGameDetailFromSearch(Pid, Pos, Tis, p4, p5, UniverseId, p6, SortPos, GameSetTypeId, RowOnPage, p7, TileType, p8)
			-- upvalues: Map (copy), SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), GameDetailReferralModule (upval), p3 (copy), getPageName (copy), startGameDetailSourceSession (copy)
			local PageName = getPageName(p6)
			local p9 = p5 or ""
			startGameDetailSourceSession()
			GameDetailReferralModule(p3, PageName, {
				pg = getPageName(p6),
				tis = Tis,
				pid = Pid,
				ad = if p4 then "yes" else "no",
				nativeAdData = p9,
				universeId = UniverseId,
				pos = Pos,
				sortPos = SortPos,
				gameSetTypeId = GameSetTypeId,
				rowOnPage = RowOnPage,
				topicDataPosition = p7 or Pos,
				tileType = TileType,
				seeAllFlag = p8 or 0
			})
		end
		
		function ReportMethods.reportOpenGameDetailFromPeopleList(FriendId, Position, AbsolutePosition, Pid, UniverseId, FromWhere, p4)
			-- upvalues: AppPage (upval), Map (copy), SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), GameDetailReferralModule (upval), p3 (copy), getPageName (copy), startGameDetailSourceSession (copy)
			local Home = AppPage.Home
			local PageName = getPageName(Home)
			startGameDetailSourceSession()
			GameDetailReferralModule(p3, p4, {
				pg = PageName,
				friendId = FriendId,
				position = Position,
				absolutePosition = AbsolutePosition,
				pid = Pid,
				universeId = UniverseId,
				fromWhere = FromWhere
			})
		end
		
		function ReportMethods.reportOpenGameDetailFromChat(Pid, ConversationId, UniverseId, p4)
			-- upvalues: AppPage (upval), Map (copy), SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), GameDetailReferralModule (upval), p3 (copy), getPageName (copy), startGameDetailSourceSession (copy)
			local Chat = AppPage.Chat
			local PageName = getPageName(Chat)
			startGameDetailSourceSession()
			GameDetailReferralModule(p3, p4, {
				pg = PageName,
				pid = Pid,
				universeId = UniverseId,
				conversationId = ConversationId
			})
		end
		
		function ReportMethods.reportPeopleListInteraction(p4, p5, p6, p7, p8, p9)
			-- upvalues: PeopleListInteractionV2Module (upval), p2 (copy)
			PeopleListInteractionV2Module(p2.EventStream, p4, p5, p6, p8, p7, p9)
		end
		
		function ReportMethods.reportViewProfileFromPeopleList(p4, p5, p6, p7, p8)
			-- upvalues: PeopleListViewGameDetailModule (upval), p2 (copy)
			PeopleListViewGameDetailModule(p2.EventStream, p4, p5, p6, p7, p8)
		end
		
		function ReportMethods.reportPeopleListJoinGame(FriendId, Position, AbsolutePosition, PlaceId, RootPlaceId, GameInstanceId, InGameFriendCount, JoinAttemptId, Source)
			-- upvalues: SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), Players (upval), p3 (copy), Context (upval), GamePlayIntentModule (upval), startGamePlayFromFriendsListSession (copy)
			startGamePlayFromFriendsListSession()
			p3:setRBXEventStream("contactFriendFinder", "joinGameInPeopleList", {
				uid = tostring(Players.LocalPlayer.UserId),
				friendId = FriendId,
				position = Position,
				absolutePosition = AbsolutePosition,
				rootPlaceId = RootPlaceId,
				gameInstanceId = GameInstanceId,
				inGameFriendCount = InGameFriendCount,
				joinAttemptId = JoinAttemptId,
				source = Source
			})
			GamePlayIntentModule(p3, Context.PeopleListInHomePage, {
				placeId = PlaceId,
				rootPlaceId = RootPlaceId,
				joinAttemptId = JoinAttemptId,
				friendId = FriendId
			})
		end
		
		function ReportMethods.reportJoinGameInPlacesList(FriendId, PlaceId, RootPlaceId, p4, JoinAttemptId)
			-- upvalues: JoinGameInPlacesListModule (upval), p2 (copy), Context (upval), GamePlayIntentModule (upval), p3 (copy)
			JoinGameInPlacesListModule(p2.EventStream, FriendId, PlaceId, RootPlaceId, p4, JoinAttemptId)
			GamePlayIntentModule(p3, Context.GamePlayIntentInPlacesList, {
				placeId = PlaceId,
				rootPlaceId = RootPlaceId,
				joinAttemptId = JoinAttemptId,
				friendId = FriendId
			})
		end
		
		if FFlagEnableTopSongsSort then
			function ReportMethods.reportOpenGameDetailFromSongDetail(Pid, Pos, Tis, p4, p5, UniverseId, p6, RefSongId)
				-- upvalues: SetGamePlaySessionFunction (upval), p1 (copy), SessionType (upval), Map (copy), GameDetailReferralModule (upval), p3 (copy), getPageName (copy), startGameDetailSourceSession (copy)
				startGameDetailSourceSession()
				local PageName = getPageName(p6)
				GameDetailReferralModule(p3, PageName, {
					sortPos = 0,
					src = "songDetails",
					pg = PageName,
					pos = Pos,
					tis = Tis,
					refSongId = RefSongId,
					pid = Pid,
					ad = if p4 then "yes" else "no",
					nativeAdData = p5 or "",
					universeId = UniverseId
				})
			end
		end
		function ReportMethods.reportOpenModalFromGameTileForPlacesList(p4)
			-- upvalues: OpenModalFromGameTileModule (upval), p2 (copy)
			OpenModalFromGameTileModule(p2.EventStream, p4)
		end
		
		function ReportMethods.reportButtonClicked(p4, p5)
			-- upvalues: ButtonClickModule (upval), p2 (copy)
			ButtonClickModule(p2.EventStream, p4, p5)
		end
		
		function ReportMethods.reportTouchSearchInsteadForPlayerNamed(p4, p5)
			-- upvalues: ButtonClickModule (upval), p2 (copy), Map (copy), getPageName (copy)
			ButtonClickModule(p2.EventStream, getPageName(p5), "searchInsteadForPlayerNamed", p4)
		end
		
		function ReportMethods.reportTouchSwipe(p4, p5, p6, p7)
			-- upvalues: TouchSwipeModule (upval), p2 (copy)
			TouchSwipeModule(p2.EventStream, p4, p5, p6, p7)
		end
		
		return ReportMethods
	end
}