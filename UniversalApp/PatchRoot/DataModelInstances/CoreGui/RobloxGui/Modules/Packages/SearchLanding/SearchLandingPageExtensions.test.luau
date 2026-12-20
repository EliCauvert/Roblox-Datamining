local SearchLanding = script:FindFirstAncestor("SearchLanding")
local Parent = SearchLanding.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnModule = require(Parent.Dev.PlatformFlagsDev.allOn)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SearchLandingDefinitionModule = require(SearchLanding.Generated.SearchLandingDefinition)
local SearchLandingPageExtensionsModule = require(SearchLanding.SearchLandingPageExtensions)
local GameInfoDataStoreModule = require(Parent.Games.Generated.DataStores.GameInfoDataStore)
local VotesDataStoreModule = require(Parent.Games.Generated.DataStores.VotesDataStore)
local PartyStateStoreModule = require(Parent.Squads.Generated.StateStores.PartyStateStore)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function _()
	-- upvalues: Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy)
	local CallbackResult = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
	InstallTestEnvironmentModule()
	
	return CallbackResult
end

local function enterParty()
	-- upvalues: PartyStateStoreModule (copy)
	PartyStateStoreModule.get().applyParty({
		squadId = "11111111-2222-3333-4444-555555555555",
		initiatorId = 1,
		createdAtTime = "2024-01-01T00:00:00Z",
		updatedAtTime = "2024-01-01T00:00:10Z",
		parentChannelId = "channel-1",
		members = { { userId = 1 } },
		invitees = {}
	})
end

local function _game(UniverseId: number, p1)
	local config = {
		playerCount = 10,
		totalUpVotes = 90,
		totalDownVotes = 10,
		universeId = UniverseId,
		rootPlaceId = UniverseId + 1,
		name = `Game {UniverseId}`
	}
	local P1 = p1 or {}
	for i, value in P1 do
		config[i] = value
	end
	return config
end

local _ = function(SortDisplayName, Games, TopicLayoutData)
	return {
		contentType = "Game",
		sortId = SortDisplayName,
		sortDisplayName = SortDisplayName,
		games = Games,
		topicLayoutData = TopicLayoutData
	}
end

local function pillSort(SortDisplayName, List)
	local Queries = {}
	
	for _, Query in List do
		table.insert(Queries, { isTrending = true, query = Query })
	end
	return {
		contentType = "TrendingSearches",
		sortId = SortDisplayName,
		sortDisplayName = SortDisplayName,
		queries = Queries
	}
end

local function buildFrom(p2)
	-- upvalues: SearchLandingPageExtensionsModule (copy)
	return SearchLandingPageExtensionsModule.buildEntry(function()
		-- upvalues: p2 (copy)
		return p2
	end, {})
end

DescribeFunction("Search landing page response", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), _game (copy), pillSort (copy), SearchLandingPageExtensionsModule (copy), ExpectFunction (copy), buildFrom (copy)
	ItFunction("SHOULD show the kept sorts in response order, number each pill row among them and never page", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), _game (upval), pillSort (upval), SearchLandingPageExtensionsModule (upval), ExpectFunction (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local config = {
			nextSortsPageToken = "more",
			sorts = {
				{
					contentType = "Game",
					sortId = "Empty",
					sortDisplayName = "Empty",
					topicLayoutData = nil,
					games = {}
				},
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = { _game(101), (_game(102)) }
				},
				{
					contentType = "Unknown",
					sortId = "Mystery",
					games = { (_game(103)) }
				},
				{
					contentType = "Game",
					sortId = "NoGames",
					sortDisplayName = "NoGames",
					games = nil,
					topicLayoutData = nil
				},
				pillSort("TrendingSearches", { "obby", "tycoon" }),
				(pillSort("Related", {}))
			}
		}
		local ComponentInputData = SearchLandingPageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData
		local List = {}
		
		for _, value in ComponentInputData.entry_order do
			for _, value1 in { "Jump_Back_In", "TrendingSearches", "Related" } do
				if string.sub(value, 1, #value1) == value1 then
					table.insert(List, value1)
				end
			end
		end
		ExpectFunction(List).toEqual({
			"Jump_Back_In",
			"TrendingSearches",
			"TrendingSearches",
			"Related",
			"Related"
		})
		ExpectFunction(#ComponentInputData.entry_order).toBe(5)
		ExpectFunction(ComponentInputData.next_page_token).toBe("")
		local List1 = {}
		
		for _, universeItem in ComponentInputData.entry_map.Jump_Back_In.universe_items do
			table.insert(List1, universeItem.universe_id)
		end
		ExpectFunction(List1).toEqual({ "101", "102" })
		ExpectFunction(ComponentInputData.entry_map.TrendingSearches.sort_position).toBe(2)
		ExpectFunction(ComponentInputData.entry_map.Related.sort_position).toBe(3)
		ExpectFunction(ComponentInputData.entry_map.TrendingSearches.follow_up_queries[2].value).toBe("tycoon")
	end)
	ItFunction("SHOULD read a trending search from its `query` field only", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), pillSort (upval), SearchLandingPageExtensionsModule (upval), ExpectFunction (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local TrendingSearches = pillSort("TrendingSearches", { "obby" })
		table.insert(TrendingSearches.queries, { searchQuery = "autocomplete shaped", isTrending = true })
		local config = { sorts = { TrendingSearches } }
		local List = {}
		
		for _, followUpQuery in SearchLandingPageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData.entry_map.TrendingSearches.follow_up_queries do
			table.insert(List, followUpQuery.value)
		end
		ExpectFunction(List).toEqual({ "obby" })
	end)
	ItFunction("SHOULD carry a games sort's link path to its carousel and ignore an empty one", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), _game (upval), SearchLandingPageExtensionsModule (upval), ExpectFunction (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local config = {
			sorts = {
				{
					contentType = "Game",
					sortId = "Linked",
					sortDisplayName = "Linked",
					topicLayoutData = nil,
					games = { (_game(101)) },
					linkPath = "/the-hunt"
				},
				{
					contentType = "Game",
					sortId = "EmptyPath",
					sortDisplayName = "EmptyPath",
					topicLayoutData = nil,
					games = { (_game(102)) },
					linkPath = ""
				}
			}
		}
		local Entry = SearchLandingPageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {})
		ExpectFunction(Entry.componentInputData.entry_map.Linked.link_path).toBe("/the-hunt")
		ExpectFunction(Entry.componentInputData.entry_map.EmptyPath.link_path).toBeNil()
	end)
	ItFunction("SHOULD hide a games sort's see-all only when its topicLayoutData hideSeeAll is the string true", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), _game (upval), SearchLandingPageExtensionsModule (upval), ExpectFunction (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local config = {
			sorts = {
				{
					contentType = "Game",
					sortId = "Hidden",
					sortDisplayName = "Hidden",
					games = { (_game(101)) },
					topicLayoutData = { hideSeeAll = "true" }
				},
				{
					contentType = "Game",
					sortId = "FalseValue",
					sortDisplayName = "FalseValue",
					games = { (_game(102)) },
					topicLayoutData = { hideSeeAll = "false" }
				},
				{
					contentType = "Game",
					sortId = "OtherKey",
					sortDisplayName = "OtherKey",
					games = { (_game(103)) },
					topicLayoutData = { componentType = "GridTile" }
				},
				{
					contentType = "Game",
					sortId = "None",
					sortDisplayName = "None",
					topicLayoutData = nil,
					games = { (_game(104)) }
				}
			}
		}
		local EntryMap = SearchLandingPageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData.entry_map
		ExpectFunction(EntryMap.Hidden.hide_see_all).toBe("true")
		ExpectFunction(EntryMap.FalseValue.hide_see_all).toBeNil()
		ExpectFunction(EntryMap.OtherKey.hide_see_all).toBeNil()
		ExpectFunction(EntryMap.None.hide_see_all).toBeNil()
	end)
	ItFunction("SHOULD keep a pill row that has no display name", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), pillSort (upval), SearchLandingPageExtensionsModule (upval), ExpectFunction (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		local Nameless = pillSort("Nameless", { "obby" })
		Nameless.sortDisplayName = nil
		local config = { sorts = { Nameless } }
		ExpectFunction(SearchLandingPageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData.entry_map.Nameless.follow_up_queries[1].value).toBe("obby")
	end)
	ItFunction("SHOULD fail the build when the response has no sorts", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), buildFrom (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		ExpectFunction(buildFrom({ nextSortsPageToken = "" })).toBeNil()
	end)
end)
DescribeFunction("Search landing request", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), ExpectFunction (copy), SearchLandingPageExtensionsModule (copy), SearchLandingDefinitionModule (copy), enterParty (copy), PartyStateStoreModule (copy)
	ItFunction("SHOULD key the page SearchLanding, the key its templates' refresh and load-more name, in a squad or not", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), SearchLandingPageExtensionsModule (upval), SearchLandingDefinitionModule (upval), enterParty (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		ExpectFunction(SearchLandingPageExtensionsModule.dataKey({})).toBe(SearchLandingDefinitionModule.sduiPage.surfaceKey)
		enterParty()
		ExpectFunction(SearchLandingPageExtensionsModule.dataKey({})).toBe(SearchLandingDefinitionModule.sduiPage.surfaceKey)
	end)
	ItFunction("SHOULD send surface party only while the user is in a squad", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), SearchLandingPageExtensionsModule (upval), enterParty (upval), PartyStateStoreModule (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		ExpectFunction(SearchLandingPageExtensionsModule.requestFields({}, nil).surface).toBeNil()
		enterParty()
		ExpectFunction(SearchLandingPageExtensionsModule.requestFields({}, nil).surface).toBe("party")
		PartyStateStoreModule.get().clearParty()
		ExpectFunction(SearchLandingPageExtensionsModule.requestFields({}, nil).surface).toBeNil()
	end)
end)
DescribeFunction("Search landing games written for the tile", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), SearchLandingPageExtensionsModule (copy), _game (copy), GameInfoDataStoreModule (copy), ExpectFunction (copy), VotesDataStoreModule (copy)
	local function _(Games)
		return {
			sorts = {
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = Games
				}
			}
		}
	end
	
	ItFunction("SHOULD write each game's name, player count and votes to the shared stores on a live response", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), SearchLandingPageExtensionsModule (upval), _game (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval), VotesDataStoreModule (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		SearchLandingPageExtensionsModule.beforePageBuild({
			sorts = {
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = { (_game(101, { name = "Obby", playerCount = 7 })) }
				}
			}
		}, {}, false)
		local DataResult = GameInfoDataStoreModule.get().get("101").data(false)
		ExpectFunction(DataResult.name).toBe("Obby")
		ExpectFunction(DataResult.playerCount).toBe(7)
		ExpectFunction(DataResult.rootPlaceId).toBe(102)
		local DataResult1 = VotesDataStoreModule.get().get("101").data(false)
		ExpectFunction(DataResult1.upVotes).toBe(90)
		ExpectFunction(DataResult1.downVotes).toBe(10)
	end)
	ItFunction("SHOULD write votes only as a pair, never a record with a missing count", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), SearchLandingPageExtensionsModule (upval), _game (upval), ExpectFunction (upval), VotesDataStoreModule (upval), GameInfoDataStoreModule (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		SearchLandingPageExtensionsModule.beforePageBuild({
			sorts = {
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = {
						_game(301, { totalDownVotes = false }),
						_game(302, { totalUpVotes = false, totalDownVotes = false }),
						(_game(303))
					}
				}
			}
		}, {}, false)
		ExpectFunction(VotesDataStoreModule.get().get("301").data(false)).toBeNil()
		ExpectFunction(VotesDataStoreModule.get().get("302").data(false)).toBeNil()
		ExpectFunction(VotesDataStoreModule.get().get("303").data(false).upVotes).toBe(90)
		ExpectFunction(GameInfoDataStoreModule.get().get("301").data(false).id).toBe(301)
	end)
	ItFunction("SHOULD write nothing for a sort that is not a Game sort and skip a game with no root place id", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), SearchLandingPageExtensionsModule (upval), _game (upval), ExpectFunction (upval), GameInfoDataStoreModule (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		SearchLandingPageExtensionsModule.beforePageBuild({
			sorts = {
				{
					contentType = "Unknown",
					sortId = "Mystery",
					games = { (_game(201)) }
				},
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = { _game(202, { rootPlaceId = false }), (_game(203)) }
				}
			}
		}, {}, false)
		ExpectFunction(GameInfoDataStoreModule.get().get("201").data(false)).toBeNil()
		ExpectFunction(GameInfoDataStoreModule.get().get("202").data(false)).toBeNil()
		ExpectFunction(GameInfoDataStoreModule.get().get("203").data(false).id).toBe(203)
	end)
	ItFunction("SHOULD NOT overwrite a newer field already in the store with a stored copy", function()
		-- upvalues: Callback (upval), AllOnModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), SearchLandingPageExtensionsModule (upval), _game (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		local _ = Callback({ flags = AllOnModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		SearchLandingPageExtensionsModule.beforePageBuild({
			sorts = {
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = { (_game(101, { name = "Fresh", playerCount = 500 })) }
				}
			}
		}, {}, false)
		SearchLandingPageExtensionsModule.beforePageBuild({
			sorts = {
				{
					contentType = "Game",
					sortId = "Jump_Back_In",
					sortDisplayName = "Jump_Back_In",
					topicLayoutData = nil,
					games = { (_game(101, { name = "Stale", playerCount = 3 })) }
				}
			}
		}, {}, true)
		local DataResult = GameInfoDataStoreModule.get().get("101").data(false)
		ExpectFunction(DataResult.name).toBe("Fresh")
		ExpectFunction(DataResult.playerCount).toBe(500)
	end)
end)