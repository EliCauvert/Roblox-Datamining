local SearchGamesPage = script:FindFirstAncestor("SearchGamesPage")
local Parent = SearchGamesPage.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchGamesPageDefinitionModule = require(SearchGamesPage.Generated.SearchGamesPageDefinition)
local SearchGamesPagePageExtensionsModule = require(SearchGamesPage.SearchGamesPagePageExtensions)
local GameInfoDataStoreModule = require(Parent.Games.Generated.DataStores.GameInfoDataStore)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local VotesDataStoreModule = require(Parent.Games.Generated.DataStores.VotesDataStore)
local DISPLAYLOCATIONSEARCHRESULTS = require(Parent.OmniFeedSduiMapper.SearchSduiLocations).DISPLAY_LOCATION_SEARCH_RESULTS
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)

local function _game(UniverseId: number, p1)
	local config = {
		contentType = "game",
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

local function _(p2)
	return {
		contentGroupType = "Game",
		topicId = "t",
		contents = { p2 }
	}
end

local function textGroup(Name, SafetyResource)
	return {
		contentGroupType = "Text",
		topicId = `topic-{Name}`,
		contents = {
			{
				contentType = "Text",
				name = Name,
				safetyResource = SafetyResource
			}
		}
	}
end

local function buildFrom(p2)
	-- upvalues: SearchGamesPagePageExtensionsModule (copy)
	return SearchGamesPagePageExtensionsModule.buildEntry(function()
		-- upvalues: p2 (copy)
		return p2
	end, {})
end

DescribeFunction("Search games page response", function()
	-- upvalues: ItFunction (copy), Callback (copy), textGroup (copy), _game (copy), SearchGamesPagePageExtensionsModule (copy), ExpectFunction (copy), DISPLAYLOCATIONSEARCHRESULTS (copy), SearchGamesPageDefinitionModule (copy), buildFrom (copy)
	ItFunction("SHOULD show each game and text group in response order and leave out a user group", function()
		-- upvalues: Callback (upval), textGroup (upval), _game (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		Callback()
		local config = {
			searchResults = {
				textGroup("Banner"),
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(101)) }
				},
				{
					contentGroupType = "User",
					contents = { { contentType = "User", id = 5 } }
				},
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(102)) }
				}
			}
		}
		local Entry = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {})
		local ComponentInputData = Entry.componentInputData
		ExpectFunction(Entry.robloxComponentType).toBe(DISPLAYLOCATIONSEARCHRESULTS.rootComponentType)
		ExpectFunction(#ComponentInputData.entry_order).toBe(3)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].text).toBe("Banner")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].universe_id).toBe("101")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[3]].universe_id).toBe("102")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.gameTile)
	end)
	ItFunction("SHOULD name the Games tab's own search uuid and the query on the root, for the templates' refresh and impressions", function()
		-- upvalues: Callback (upval), SearchGamesPagePageExtensionsModule (upval), _game (upval), ExpectFunction (upval), SearchGamesPageDefinitionModule (upval)
		Callback()
		local ComponentInputData = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: _game (upval)
			return {
				searchResults = {
					{
						contentGroupType = "Game",
						topicId = "t",
						contents = { (_game(101)) }
					}
				}
			}
		end, { gamesSearchUuid = "games-uuid", searchKeyword = "obby" }).componentInputData
		ExpectFunction(ComponentInputData.search_session_id).toBe("games-uuid")
		ExpectFunction(ComponentInputData.search_query).toBe("obby")
		ExpectFunction(ComponentInputData.config_key).toBe(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "games-uuid", searchKeyword = "obby" }))
		ExpectFunction(ComponentInputData.surface_key).toBe(SearchGamesPageDefinitionModule.sduiPage.surfaceKey)
	end)
	ItFunction("SHOULD show one universe twice when two game groups carry it", function()
		-- upvalues: Callback (upval), _game (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(101, { isSponsored = true })) }
				},
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(101)) }
				}
			}
		}
		local ComponentInputData = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(2)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].universe_id).toBe("101")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].universe_id).toBe("101")
	end)
	ItFunction("SHOULD give the emphasis tile only to the first game, and only when it carries the flag", function()
		-- upvalues: Callback (upval), _game (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		Callback()
		local config = {
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(101, { emphasis = true })) }
				},
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(102, { emphasis = true })) }
				}
			}
		}
		local ComponentInputData = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData
		local config1 = {
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(101)) }
				},
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(102, { emphasis = true })) }
				}
			}
		}
		local ComponentInputData1 = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config1 (copy)
			return config1
		end, {}).componentInputData
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.emphasisTile)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.gameTile)
		ExpectFunction(ComponentInputData1.entry_map[ComponentInputData1.entry_order[1]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.gameTile)
		ExpectFunction(ComponentInputData1.entry_map[ComponentInputData1.entry_order[2]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.gameTile)
	end)
	ItFunction("SHOULD carry a text group's safety resource only when it has both fields", function()
		-- upvalues: Callback (upval), textGroup (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			searchResults = {
				textGroup("Whole", {
					moderationCategory = "SelfHarm",
					textFilterRequestId = "req-1"
				}),
				(textGroup("Partial", { moderationCategory = "SelfHarm" }))
			}
		}
		local ComponentInputData = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData
		local Entry = ComponentInputData.entry_map[ComponentInputData.entry_order[1]]
		local Entry1 = ComponentInputData.entry_map[ComponentInputData.entry_order[2]]
		ExpectFunction(Entry.moderation_category).toBe("SelfHarm")
		ExpectFunction(Entry.text_filter_request_id).toBe("req-1")
		ExpectFunction(Entry1.moderation_category).toBeNil()
		ExpectFunction(Entry1.text_filter_request_id).toBeNil()
	end)
	ItFunction("SHOULD keep a game with no root place id in the feed (emphasis stays on it) and leave out a group with no contents", function()
		-- upvalues: Callback (upval), _game (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		Callback()
		local config = {
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(101, { rootPlaceId = false, emphasis = true })) }
				},
				{ contentGroupType = "Game", contents = {} },
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(102, { emphasis = true })) }
				}
			}
		}
		local ComponentInputData = SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(2)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].universe_id).toBe("101")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].universe_id).toBe("102")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.emphasisTile)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.gameTile)
	end)
	ItFunction("SHOULD name a text group by its topic, so a later page's banner never takes an earlier one's id", function()
		-- upvalues: Callback (upval), textGroup (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		
		local function bannerIdOf(TopicId)
			-- upvalues: textGroup (upval), SearchGamesPagePageExtensionsModule (upval)
			local Banner = textGroup("Banner")
			Banner.topicId = TopicId
			local config = { searchResults = { Banner } }
			
			return SearchGamesPagePageExtensionsModule.buildEntry(function()
				-- upvalues: config (copy)
				return config
			end, {}).componentInputData.entry_order[1]
		end
		
		ExpectFunction((bannerIdOf("first-page"))).never.toBe((bannerIdOf("second-page")))
	end)
	ItFunction("SHOULD carry the response's token to the root, and none when it is empty", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), _game (upval), SearchGamesPagePageExtensionsModule (upval)
		Callback()
		local config = {
			nextPageToken = "t2",
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(1)) }
				}
			}
		}
		ExpectFunction(SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData.next_page_token).toBe("t2")
		local config1 = {
			nextPageToken = "",
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(1)) }
				}
			}
		}
		ExpectFunction(SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config1 (copy)
			return config1
		end, {}).componentInputData.next_page_token).toBe("")
	end)
	ItFunction("SHOULD give no entry for a response with no searchResults, and an empty feed for an empty list", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), buildFrom (upval), SearchGamesPagePageExtensionsModule (upval)
		Callback()
		ExpectFunction(buildFrom({ filteredSearchKeyword = "x" })).toBeNil()
		local config = { searchResults = {} }
		ExpectFunction(#SearchGamesPagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {}).componentInputData.entry_order).toBe(0)
	end)
end)

local _ = function(GamesSearchUuid)
	-- upvalues: GetSduiClientPageScopeModule (copy), SearchGamesPagePageExtensionsModule (copy)
	return GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = GamesSearchUuid }))
end

DescribeFunction("Search games page request", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), Callback (copy), TokenScaleAtPreferenceModule (copy), ExpectFunction (copy), GetSduiClientPageScopeModule (copy), SearchGamesPagePageExtensionsModule (copy)
	ItFunction("SHOULD send the viewport in design-space units, divided by the platform scale", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval), GetSduiClientPageScopeModule (upval), SearchGamesPagePageExtensionsModule (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDisableLuaAppConsoleScale = false
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) }, { flags = DefaultHostFlagsModuleResult })
		CallbackResult2.setTokenScale(2)
		local PlatformScale: number = CallbackResult2.getPlatformScale(false)
		
		if TokenScaleAtPreferenceModule(2) == 2 then
			ExpectFunction(PlatformScale).never.toBe(1)
		end
		local _ = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "scale" }))
		local RequestFieldsResult = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "scale" }, nil)
		ExpectFunction(RequestFieldsResult.viewportWidth).toBeCloseTo(1200 / PlatformScale, 2)
		ExpectFunction(RequestFieldsResult.viewportHeight).toBeCloseTo(800 / PlatformScale, 2)
	end)
	ItFunction("SHOULD keep one viewport for a search: later sends reuse it, a new search samples again", function()
		-- upvalues: Callback (upval), GetSduiClientPageScopeModule (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) })
		local _ = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "one" }))
		local _ = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "two" }))
		local RequestFieldsResult = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "one" }, nil)
		CallbackResult2.setViewportSize(Vector2.new(600, 400))
		local RequestFieldsResult1 = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "one" }, { nextPage = true })
		local RequestFieldsResult2 = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "two" }, nil)
		ExpectFunction(RequestFieldsResult1.viewportWidth).toBe(RequestFieldsResult.viewportWidth)
		ExpectFunction(RequestFieldsResult1.viewportHeight).toBe(RequestFieldsResult.viewportHeight)
		ExpectFunction(RequestFieldsResult2.viewportWidth).never.toBe(RequestFieldsResult.viewportWidth)
	end)
	ItFunction("SHOULD keep each search's viewport for the life of its page, whatever search sent last", function()
		-- upvalues: Callback (upval), GetSduiClientPageScopeModule (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) })
		local SduiClientPageScopeModule = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "old" }))
		local SduiClientPageScopeModule1 = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "new" }))
		local RequestFieldsResult = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "old" }, nil)
		CallbackResult2.setViewportSize(Vector2.new(600, 400))
		local RequestFieldsResult1 = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "new" }, nil)
		local RequestFieldsResult2 = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "old" }, { nextPage = true })
		ExpectFunction(RequestFieldsResult2.viewportWidth).toBe(RequestFieldsResult.viewportWidth)
		ExpectFunction(RequestFieldsResult2.viewportHeight).toBe(RequestFieldsResult.viewportHeight)
		ExpectFunction(RequestFieldsResult1.viewportWidth).never.toBe(RequestFieldsResult.viewportWidth)
		ExpectFunction(SduiClientPageScopeModule).never.toBe(SduiClientPageScopeModule1)
	end)
	ItFunction("SHOULD reuse the held viewport on a refresh: only an unknown viewport is sampled again", function()
		-- upvalues: Callback (upval), GetSduiClientPageScopeModule (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 800) })
		local _ = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "refresh" }))
		local RequestFieldsResult = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "refresh" }, nil)
		CallbackResult2.setViewportSize(Vector2.new(600, 400))
		local RequestFieldsResult1 = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "refresh" }, { nextPage = false, refresh = true })
		ExpectFunction(RequestFieldsResult1.viewportWidth).toBe(RequestFieldsResult.viewportWidth)
		ExpectFunction(RequestFieldsResult1.viewportHeight).toBe(RequestFieldsResult.viewportHeight)
	end)
	ItFunction("SHOULD send no viewport while Display reports its 1x1 placeholder, and sample again on the next send", function()
		-- upvalues: Callback (upval), GetSduiClientPageScopeModule (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1, 1) })
		local _ = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "late" }))
		local RequestFieldsResult = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "late" }, nil)
		CallbackResult2.setViewportSize(Vector2.new(1200, 800))
		local RequestFieldsResult1 = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "late" }, nil)
		ExpectFunction(RequestFieldsResult.viewportWidth).toBeNil()
		ExpectFunction(RequestFieldsResult.viewportHeight).toBeNil()
		ExpectFunction(RequestFieldsResult1.viewportWidth).never.toBeNil()
	end)
	ItFunction("SHOULD NOT sample on a next page: an unknown first viewport stays unsent", function()
		-- upvalues: Callback (upval), GetSduiClientPageScopeModule (upval), SearchGamesPagePageExtensionsModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1, 1) })
		local _ = GetSduiClientPageScopeModule(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "append" }))
		SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "append" }, nil)
		CallbackResult2.setViewportSize(Vector2.new(1200, 800))
		local RequestFieldsResult = SearchGamesPagePageExtensionsModule.requestFields({ gamesSearchUuid = "append" }, { nextPage = true })
		ExpectFunction(RequestFieldsResult.viewportWidth).toBeNil()
		ExpectFunction(RequestFieldsResult.viewportHeight).toBeNil()
	end)
	ItFunction("SHOULD key the page's data by the Games tab's own search uuid", function()
		-- upvalues: ExpectFunction (upval), SearchGamesPagePageExtensionsModule (upval)
		ExpectFunction(SearchGamesPagePageExtensionsModule.dataKey({ gamesSearchUuid = "g-1", searchUuid = "s-1" })).toBe("SearchGamesPage-g-1")
	end)
end)
DescribeFunction("Search games written for the tile", function()
	-- upvalues: ItFunction (copy), Callback (copy), SearchGamesPagePageExtensionsModule (copy), _game (copy), GameInfoDataStoreModule (copy), ExpectFunction (copy), VotesDataStoreModule (copy), DescribeFunction (copy), DISPLAYLOCATIONSEARCHRESULTS (copy)
	local function response(List)
		local SearchResults = {}
		
		for _, value in List do
			table.insert(SearchResults, {
				contentGroupType = "Game",
				topicId = "t",
				contents = { value }
			})
		end
		return { searchResults = SearchResults }
	end
	
	ItFunction("SHOULD write each game's name, player count and votes to the shared stores on a live response", function()
		-- upvalues: Callback (upval), SearchGamesPagePageExtensionsModule (upval), response (copy), _game (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval), VotesDataStoreModule (upval)
		Callback()
		SearchGamesPagePageExtensionsModule.beforePageBuild(response({ (_game(101, { name = "Obby", playerCount = 7 })) }), {}, false)
		local DataResult = GameInfoDataStoreModule.get().get("101").data(false)
		ExpectFunction(DataResult.name).toBe("Obby")
		ExpectFunction(DataResult.playerCount).toBe(7)
		ExpectFunction(DataResult.rootPlaceId).toBe(102)
		local DataResult1 = VotesDataStoreModule.get().get("101").data(false)
		ExpectFunction(DataResult1.upVotes).toBe(90)
		ExpectFunction(DataResult1.downVotes).toBe(10)
	end)
	ItFunction("SHOULD write votes only as a pair and skip a game with no root place id or a non-Game group", function()
		-- upvalues: Callback (upval), SearchGamesPagePageExtensionsModule (upval), _game (upval), ExpectFunction (upval), VotesDataStoreModule (upval), GameInfoDataStoreModule (upval)
		Callback()
		SearchGamesPagePageExtensionsModule.beforePageBuild({
			searchResults = {
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(301, { totalDownVotes = false })) }
				},
				{
					contentGroupType = "Game",
					topicId = "t",
					contents = { (_game(302, { rootPlaceId = false })) }
				},
				{ contentGroupType = "Text", contents = { (_game(303)) } }
			}
		}, {}, false)
		ExpectFunction(VotesDataStoreModule.get().get("301").data(false)).toBeNil()
		ExpectFunction(GameInfoDataStoreModule.get().get("301").data(false).id).toBe(301)
		ExpectFunction(GameInfoDataStoreModule.get().get("302").data(false)).toBeNil()
		ExpectFunction(GameInfoDataStoreModule.get().get("303").data(false)).toBeNil()
	end)
	ItFunction("SHOULD NOT overwrite a newer field already in the store with a stored copy", function()
		-- upvalues: Callback (upval), SearchGamesPagePageExtensionsModule (upval), response (copy), _game (upval), GameInfoDataStoreModule (upval), ExpectFunction (upval)
		Callback()
		SearchGamesPagePageExtensionsModule.beforePageBuild(response({ (_game(101, { name = "Fresh", playerCount = 500 })) }), {}, false)
		SearchGamesPagePageExtensionsModule.beforePageBuild(response({ (_game(101, { name = "Stale", playerCount = 3 })) }), {}, true)
		local DataResult = GameInfoDataStoreModule.get().get("101").data(false)
		ExpectFunction(DataResult.name).toBe("Fresh")
		ExpectFunction(DataResult.playerCount).toBe(500)
	end)
	DescribeFunction("isEmpty", function()
		-- upvalues: SearchGamesPagePageExtensionsModule (upval), DISPLAYLOCATIONSEARCHRESULTS (upval), ItFunction (upval), ExpectFunction (upval)
		local function emptyFor(p2)
			-- upvalues: SearchGamesPagePageExtensionsModule (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
			return SearchGamesPagePageExtensionsModule.isEmpty(function(Identifier)
				-- upvalues: DISPLAYLOCATIONSEARCHRESULTS (upval), p2 (copy)
				return if Identifier == DISPLAYLOCATIONSEARCHRESULTS.identifier then p2 else nil
			end)
		end
		
		ItFunction("SHOULD not be empty before the page has built its feed", function()
			-- upvalues: ExpectFunction (upval), emptyFor (copy)
			ExpectFunction(emptyFor(nil)).toBe(false)
		end)
		ItFunction("SHOULD be empty for a response with no result to show, and not for one with a tile", function()
			-- upvalues: ExpectFunction (upval), emptyFor (copy)
			ExpectFunction(emptyFor({ entry_order = {}, entry_map = {} })).toBe(true)
			ExpectFunction(emptyFor({ entry_order = { "game_1" }, entry_map = { game_1 = {} } })).toBe(false)
		end)
	end)
end)