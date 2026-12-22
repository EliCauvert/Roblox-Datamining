local JestGlobalsModule = require(script:FindFirstAncestor("OmniFeedSduiMapper").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchSduiLocationsModule = require(script.Parent.SearchSduiLocations)
local SearchSduiMapperModule = require(script.Parent.SearchSduiMapper)
local DISPLAYLOCATIONSEARCHLANDING = SearchSduiLocationsModule.DISPLAY_LOCATION_SEARCH_LANDING
local DISPLAYLOCATIONSEARCHRESULTS = SearchSduiLocationsModule.DISPLAY_LOCATION_SEARCH_RESULTS
local DISPLAYLOCATIONSEARCHPEOPLETAB = SearchSduiLocationsModule.DISPLAY_LOCATION_SEARCH_PEOPLE_TAB
DescribeFunction("SearchSduiMapper", function()
	-- upvalues: ItFunction (copy), SearchSduiMapperModule (copy), ExpectFunction (copy), DISPLAYLOCATIONSEARCHLANDING (copy), DISPLAYLOCATIONSEARCHRESULTS (copy), DISPLAYLOCATIONSEARCHPEOPLETAB (copy)
	ItFunction("SHOULD map a games group to one carousel entry with its title and games in order", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHLANDING (upval)
		local DISPLAYLOCATIONSEARCHLANDING1 = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "Jump_Back_In",
					title = "Continue Playing",
					games = { { universeId = 10253248401 }, { universeId = 42 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING")
		ExpectFunction(DISPLAYLOCATIONSEARCHLANDING1.robloxComponentType).toBe(DISPLAYLOCATIONSEARCHLANDING.rootComponentType)
		ExpectFunction(DISPLAYLOCATIONSEARCHLANDING1.identifier).toBe(DISPLAYLOCATIONSEARCHLANDING.identifier)
		local ComponentInputData = DISPLAYLOCATIONSEARCHLANDING1.componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "Jump_Back_In" })
		local JumpBackIn = ComponentInputData.entry_map.Jump_Back_In
		ExpectFunction(JumpBackIn.roblox_component).toBe(DISPLAYLOCATIONSEARCHLANDING.tileCarousel)
		ExpectFunction(JumpBackIn.title).toBe("Continue Playing")
		ExpectFunction(JumpBackIn.sort_id).toBe("Jump_Back_In")
		ExpectFunction(JumpBackIn.primary_sort_id).toBe("Jump_Back_In")
		ExpectFunction(JumpBackIn.universe_items).toEqual({ { universe_id = "10253248401" }, { universe_id = "42" } })
	end)
	ItFunction("SHOULD pass a games group's link path to its carousel only when it has one", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local EntryMap = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "linked",
					title = "Linked",
					linkPath = "/the-hunt",
					games = { { universeId = 1 } }
				},
				{
					kind = "tiles",
					id = "plain",
					title = "Plain",
					games = { { universeId = 2 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.entry_map
		ExpectFunction(EntryMap.linked.link_path).toBe("/the-hunt")
		ExpectFunction(EntryMap.plain.link_path).toBeNil()
	end)
	ItFunction("SHOULD pass hide_see_all to a games group's carousel only when the group hides its see-all", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local EntryMap = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "hidden",
					title = "Hidden",
					hideSeeAll = true,
					games = { { universeId = 1 } }
				},
				{
					kind = "tiles",
					id = "shown",
					title = "Shown",
					hideSeeAll = false,
					games = { { universeId = 2 } }
				},
				{
					kind = "tiles",
					id = "plain",
					title = "Plain",
					games = { { universeId = 3 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.entry_map
		ExpectFunction(EntryMap.hidden.hide_see_all).toBe("true")
		ExpectFunction(EntryMap.shown.hide_see_all).toBeNil()
		ExpectFunction(EntryMap.plain.hide_see_all).toBeNil()
	end)
	ItFunction("SHOULD map a pills group to a title header and one footer entry of pills with their positions", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHLANDING (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "games",
					title = "Games",
					games = { { universeId = 1 } }
				},
				{
					kind = "pills",
					id = "TrendingSearches",
					title = "Try searching for",
					queries = { "obby", "tycoon" }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "games", "TrendingSearches_header", "TrendingSearches" })
		ExpectFunction(ComponentInputData.entry_map.TrendingSearches_header).toEqual({
			title_text = "Try searching for",
			roblox_component = DISPLAYLOCATIONSEARCHLANDING.sectionHeader
		})
		ExpectFunction(ComponentInputData.entry_map.TrendingSearches).toEqual({
			sort_id = "TrendingSearches",
			sort_position = 2,
			roblox_component = DISPLAYLOCATIONSEARCHLANDING.pillFooter,
			follow_up_queries = {
				{ value = "obby", position = 1 },
				{ value = "tycoon", position = 2 }
			}
		})
	end)
	ItFunction("SHOULD leave out a games group with no games", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = {
				{ kind = "tiles", id = "none", title = "None", games = {} },
				{
					kind = "tiles",
					id = "some",
					title = "Some",
					games = { { universeId = 1 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.entry_order).toEqual({ "some" })
	end)
	ItFunction("SHOULD keep a pills group with no queries", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = {
				{
					kind = "pills",
					id = "noQueries",
					title = "No queries",
					queries = {}
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.entry_order).toEqual({ "noQueries_header", "noQueries" })
	end)
	ItFunction("SHOULD show a group once when the adapter hands two with the same id", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "a",
					title = "First",
					games = { { universeId = 1 } }
				},
				{
					kind = "tiles",
					id = "a",
					title = "Second",
					games = { { universeId = 2 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "a" })
		ExpectFunction(ComponentInputData.entry_map.a.title).toBe("First")
	end)
	ItFunction("SHOULD number a pills group by its place among the groups shown", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = {
				{ kind = "tiles", id = "none", title = "None", games = {} },
				{
					kind = "pills",
					id = "trending",
					title = "Trending",
					queries = { "obby" }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.entry_map.trending.sort_position).toBe(1)
	end)
	ItFunction("SHOULD not let a pills group's header overwrite a group that has that id", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHLANDING (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "x_header",
					title = "Tiles",
					games = { { universeId = 1 } }
				},
				{
					kind = "pills",
					id = "x",
					title = "Pills",
					queries = { "obby" }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "x_header" })
		ExpectFunction(ComponentInputData.entry_map.x_header.roblox_component).toBe(DISPLAYLOCATIONSEARCHLANDING.tileCarousel)
	end)
	ItFunction("SHOULD drop a games group whose id is a pills group's header id", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHLANDING (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{
					kind = "pills",
					id = "x",
					title = "Pills",
					queries = { "obby" }
				},
				{
					kind = "tiles",
					id = "x_header",
					title = "Tiles",
					games = { { universeId = 1 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "x_header", "x" })
		ExpectFunction(ComponentInputData.entry_map.x_header.roblox_component).toBe(DISPLAYLOCATIONSEARCHLANDING.sectionHeader)
	end)
	ItFunction("SHOULD build a root with no entries for a feed with no groups", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({ groups = {} }, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData).toEqual({ next_page_token = "", entry_map = {}, entry_order = {} })
	end)
	ItFunction("SHOULD carry the feed's paging token on the root", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			nextPageToken = "token-2",
			groups = {
				{
					kind = "tiles",
					id = "a",
					title = "A",
					games = { { universeId = 1 } }
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.next_page_token).toBe("token-2")
	end)
	ItFunction("SHOULD build the results root for a game group's tile, naming its universe and the group's own id", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		local DISPLAYLOCATIONSEARCHRESULTS1 = SearchSduiMapperModule({
			groups = { { kind = "game", id = "game_42", universeId = 42 } }
		}, "DISPLAY_LOCATION_SEARCH_RESULTS")
		ExpectFunction(DISPLAYLOCATIONSEARCHRESULTS1.robloxComponentType).toBe(DISPLAYLOCATIONSEARCHRESULTS.rootComponentType)
		ExpectFunction(DISPLAYLOCATIONSEARCHRESULTS1.identifier).toBe(DISPLAYLOCATIONSEARCHRESULTS.identifier)
		local ComponentInputData = DISPLAYLOCATIONSEARCHRESULTS1.componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "game_42" })
		ExpectFunction(ComponentInputData.entry_map.game_42).toEqual({
			universe_id = "42",
			roblox_component = DISPLAYLOCATIONSEARCHRESULTS.gameTile
		})
	end)
	ItFunction("SHOULD carry the search's id and query on the results root so the feed's refresh and impressions name them", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local ComponentInputData = SearchSduiMapperModule({
			searchId = "uuid-1",
			searchQuery = "obby",
			configKey = "Page-uuid-1",
			surfaceKey = "Surface",
			groups = {}
		}, "DISPLAY_LOCATION_SEARCH_RESULTS").componentInputData
		ExpectFunction(ComponentInputData.search_session_id).toBe("uuid-1")
		ExpectFunction(ComponentInputData.search_query).toBe("obby")
		ExpectFunction(ComponentInputData.config_key).toBe("Page-uuid-1")
		ExpectFunction(ComponentInputData.surface_key).toBe("Surface")
	end)
	ItFunction("SHOULD leave the search id and query off a feed that names none", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local ComponentInputData = SearchSduiMapperModule({ groups = {} }, "DISPLAY_LOCATION_SEARCH_RESULTS").componentInputData
		ExpectFunction(ComponentInputData.search_session_id).toBeNil()
		ExpectFunction(ComponentInputData.search_query).toBeNil()
	end)
	ItFunction("SHOULD map an emphasised game group to the emphasis tile", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		local EntryMap = SearchSduiMapperModule({
			groups = {
				{
					kind = "game",
					id = "game_7",
					universeId = 7,
					emphasis = true
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_RESULTS").componentInputData.entry_map
		ExpectFunction(EntryMap.game_7.roblox_component).toBe(DISPLAYLOCATIONSEARCHRESULTS.emphasisTile)
		ExpectFunction(EntryMap.game_7.universe_id).toBe("7")
	end)
	ItFunction("SHOULD map a text group to a banner entry with its text and, when it has one, its safety resource", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{ kind = "text", id = "t1", text = "No results" },
				{
					kind = "text",
					id = "t2",
					text = "Help is available",
					safetyResource = {
						moderationCategory = "SelfHarm",
						textFilterRequestId = "req-1"
					}
				}
			}
		}, "DISPLAY_LOCATION_SEARCH_RESULTS").componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "t1", "t2" })
		ExpectFunction(ComponentInputData.entry_map.t1).toEqual({
			text = "No results",
			roblox_component = DISPLAYLOCATIONSEARCHRESULTS.textBanner
		})
		ExpectFunction(ComponentInputData.entry_map.t2.moderation_category).toBe("SelfHarm")
		ExpectFunction(ComponentInputData.entry_map.t2.text_filter_request_id).toBe("req-1")
	end)
	ItFunction("SHOULD keep the order of mixed game and text groups", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = {
				{ kind = "text", id = "t", text = "Top" },
				{ kind = "game", id = "g1", universeId = 1 },
				{ kind = "game", id = "g2", universeId = 2 }
			}
		}, "DISPLAY_LOCATION_SEARCH_RESULTS").componentInputData.entry_order).toEqual({ "t", "g1", "g2" })
	end)
	ItFunction("SHOULD leave out a group the location has no template for", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local DISPLAYLOCATIONSEARCHRESULTS = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "carousel",
					title = "Carousel",
					games = { { universeId = 1 } }
				},
				{ kind = "game", id = "g", universeId = 2 }
			}
		}, "DISPLAY_LOCATION_SEARCH_RESULTS")
		local DISPLAYLOCATIONSEARCHLANDING = SearchSduiMapperModule({ groups = { { kind = "game", id = "g", universeId = 2 } } }, "DISPLAY_LOCATION_SEARCH_LANDING")
		ExpectFunction(DISPLAYLOCATIONSEARCHRESULTS.componentInputData.entry_order).toEqual({ "g" })
		ExpectFunction(DISPLAYLOCATIONSEARCHLANDING.componentInputData.entry_order).toEqual({})
	end)
	ItFunction("SHOULD name a previous-username match on the user row only when the search matched one", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{
					kind = "user",
					id = "user_1",
					userId = 1,
					isPreviousUsernameMatch = true
				},
				{
					kind = "user",
					id = "user_2",
					userId = 2,
					isPreviousUsernameMatch = false
				},
				{ kind = "user", id = "user_3", userId = 3 }
			}
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB").componentInputData
		ExpectFunction(ComponentInputData.entry_map.user_1.is_previous_username_match).toBe(true)
		ExpectFunction(ComponentInputData.entry_map.user_2.is_previous_username_match).toBeNil()
		ExpectFunction(ComponentInputData.entry_map.user_3.is_previous_username_match).toBeNil()
	end)
	ItFunction("SHOULD map a user group to a row entry naming the user, in the order the adapter gave", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHPEOPLETAB (upval)
		local ComponentInputData = SearchSduiMapperModule({
			groups = {
				{ kind = "user", id = "user_5", userId = 5 },
				{ kind = "user", id = "user_3", userId = 3 }
			}
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB").componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "user_5", "user_3" })
		ExpectFunction(ComponentInputData.entry_map.user_5).toEqual({
			user_id = "5",
			item_position = 1,
			roblox_component = DISPLAYLOCATIONSEARCHPEOPLETAB.userRow
		})
		ExpectFunction(ComponentInputData.entry_map.user_3.user_id).toBe("3")
	end)
	ItFunction("SHOULD give each user row its 1-based position among the groups shown and the search's session id", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local ComponentInputData = SearchSduiMapperModule({
			searchId = "uuid-1",
			groups = {
				{ kind = "text", id = "banner", text = "help" },
				{ kind = "user", id = "user_1", userId = 1 },
				{ kind = "user", id = "user_2", userId = 2 }
			}
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB").componentInputData
		ExpectFunction(ComponentInputData.entry_map.user_1.item_position).toBe(2)
		ExpectFunction(ComponentInputData.entry_map.user_2.item_position).toBe(3)
		ExpectFunction(ComponentInputData.entry_map.user_1.user_search_session_id).toBe("uuid-1")
	end)
	ItFunction("SHOULD carry the feed's pagination method on the root only when the feed has one", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		local DISPLAYLOCATIONSEARCHPEOPLETAB = SearchSduiMapperModule({
			paginationMethod = "Button",
			groups = { { kind = "user", id = "user_1", userId = 1 } }
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB")
		local DISPLAYLOCATIONSEARCHPEOPLETAB1 = SearchSduiMapperModule({
			groups = { { kind = "user", id = "user_1", userId = 1 } }
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB")
		ExpectFunction(DISPLAYLOCATIONSEARCHPEOPLETAB.componentInputData.pagination_method).toBe("Button")
		ExpectFunction(DISPLAYLOCATIONSEARCHPEOPLETAB1.componentInputData.pagination_method).toBeNil()
	end)
	ItFunction("SHOULD give the People tab its own root and row and banner components, apart from the results location's", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHRESULTS (upval)
		local DISPLAYLOCATIONSEARCHPEOPLETAB = SearchSduiMapperModule({
			groups = {
				{ kind = "text", id = "banner", text = "help" },
				{ kind = "user", id = "user_1", userId = 1 }
			}
		}, "DISPLAY_LOCATION_SEARCH_PEOPLE_TAB")
		local ComponentInputData = DISPLAYLOCATIONSEARCHPEOPLETAB.componentInputData
		ExpectFunction(DISPLAYLOCATIONSEARCHPEOPLETAB.robloxComponentType).toBe("SearchPeopleTabFeed")
		ExpectFunction(DISPLAYLOCATIONSEARCHPEOPLETAB.identifier).toBe("search_people_tab_feed")
		ExpectFunction(ComponentInputData.entry_map.banner.roblox_component).toBe("SearchPeopleTabTextBanner")
		ExpectFunction(ComponentInputData.entry_map.user_1.roblox_component).toBe("SearchPeopleTabUserRow")
		ExpectFunction(DISPLAYLOCATIONSEARCHRESULTS.userRow).toBeNil()
	end)
	ItFunction("SHOULD leave a user group out of the results location", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = { { kind = "user", id = "user_1", userId = 1 } }
		}, "DISPLAY_LOCATION_SEARCH_RESULTS").componentInputData.entry_order).toEqual({})
	end)
	ItFunction("SHOULD leave a user group out of the landing location", function()
		-- upvalues: SearchSduiMapperModule (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = { { kind = "user", id = "user_1", userId = 1 } }
		}, "DISPLAY_LOCATION_SEARCH_LANDING").componentInputData.entry_order).toEqual({})
	end)
end)