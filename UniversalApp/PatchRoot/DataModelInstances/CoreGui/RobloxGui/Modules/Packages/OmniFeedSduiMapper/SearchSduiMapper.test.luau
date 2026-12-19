local JestGlobalsModule = require(script:FindFirstAncestor("OmniFeedSduiMapper").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchSduiLocationsModule = require(script.Parent.SearchSduiLocations)
local SearchSduiMapperModule = require(script.Parent.SearchSduiMapper)
local NextEntry = next(SearchSduiLocationsModule)
local SearchSduiLocationsModuleEntry = SearchSduiLocationsModule[NextEntry]
DescribeFunction("SearchSduiMapper", function()
	-- upvalues: ItFunction (copy), SearchSduiMapperModule (copy), NextEntry (copy), ExpectFunction (copy), SearchSduiLocationsModuleEntry (copy)
	ItFunction("SHOULD map a games group to one carousel entry with its title and games in order", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval), SearchSduiLocationsModuleEntry (upval)
		local SearchSduiMapperModuleResult = SearchSduiMapperModule({
			groups = {
				{
					kind = "tiles",
					id = "Jump_Back_In",
					title = "Continue Playing",
					games = { { universeId = 10253248401 }, { universeId = 42 } }
				}
			}
		}, NextEntry)
		ExpectFunction(SearchSduiMapperModuleResult.robloxComponentType).toBe(SearchSduiLocationsModuleEntry.rootComponentType)
		ExpectFunction(SearchSduiMapperModuleResult.identifier).toBe(SearchSduiLocationsModuleEntry.identifier)
		local ComponentInputData = SearchSduiMapperModuleResult.componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "Jump_Back_In" })
		local JumpBackIn = ComponentInputData.entry_map.Jump_Back_In
		ExpectFunction(JumpBackIn.roblox_component).toBe(SearchSduiLocationsModuleEntry.tileCarousel)
		ExpectFunction(JumpBackIn.title).toBe("Continue Playing")
		ExpectFunction(JumpBackIn.sort_id).toBe("Jump_Back_In")
		ExpectFunction(JumpBackIn.primary_sort_id).toBe("Jump_Back_In")
		ExpectFunction(JumpBackIn.universe_items).toEqual({ { universe_id = "10253248401" }, { universe_id = "42" } })
	end)
	ItFunction("SHOULD pass a games group's link path to its carousel only when it has one", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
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
		}, NextEntry).componentInputData.entry_map
		ExpectFunction(EntryMap.linked.link_path).toBe("/the-hunt")
		ExpectFunction(EntryMap.plain.link_path).toBeNil()
	end)
	ItFunction("SHOULD pass hide_see_all to a games group's carousel only when the group hides its see-all", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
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
		}, NextEntry).componentInputData.entry_map
		ExpectFunction(EntryMap.hidden.hide_see_all).toBe("true")
		ExpectFunction(EntryMap.shown.hide_see_all).toBeNil()
		ExpectFunction(EntryMap.plain.hide_see_all).toBeNil()
	end)
	ItFunction("SHOULD map a pills group to a title header and one footer entry of pills with their positions", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval), SearchSduiLocationsModuleEntry (upval)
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
		}, NextEntry).componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "games", "TrendingSearches_header", "TrendingSearches" })
		ExpectFunction(ComponentInputData.entry_map.TrendingSearches_header).toEqual({
			title_text = "Try searching for",
			roblox_component = SearchSduiLocationsModuleEntry.sectionHeader
		})
		ExpectFunction(ComponentInputData.entry_map.TrendingSearches).toEqual({
			sort_id = "TrendingSearches",
			sort_position = 2,
			roblox_component = SearchSduiLocationsModuleEntry.pillFooter,
			follow_up_queries = {
				{ value = "obby", position = 1 },
				{ value = "tycoon", position = 2 }
			}
		})
	end)
	ItFunction("SHOULD leave out a games group with no games", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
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
		}, NextEntry).componentInputData.entry_order).toEqual({ "some" })
	end)
	ItFunction("SHOULD keep a pills group with no queries", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({
			groups = {
				{
					kind = "pills",
					id = "noQueries",
					title = "No queries",
					queries = {}
				}
			}
		}, NextEntry).componentInputData.entry_order).toEqual({ "noQueries_header", "noQueries" })
	end)
	ItFunction("SHOULD show a group once when the adapter hands two with the same id", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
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
		}, NextEntry).componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "a" })
		ExpectFunction(ComponentInputData.entry_map.a.title).toBe("First")
	end)
	ItFunction("SHOULD number a pills group by its place among the groups shown", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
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
		}, NextEntry).componentInputData.entry_map.trending.sort_position).toBe(1)
	end)
	ItFunction("SHOULD not let a pills group's header overwrite a group that has that id", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval), SearchSduiLocationsModuleEntry (upval)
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
		}, NextEntry).componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "x_header" })
		ExpectFunction(ComponentInputData.entry_map.x_header.roblox_component).toBe(SearchSduiLocationsModuleEntry.tileCarousel)
	end)
	ItFunction("SHOULD drop a games group whose id is a pills group's header id", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval), SearchSduiLocationsModuleEntry (upval)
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
		}, NextEntry).componentInputData
		ExpectFunction(ComponentInputData.entry_order).toEqual({ "x_header", "x" })
		ExpectFunction(ComponentInputData.entry_map.x_header.roblox_component).toBe(SearchSduiLocationsModuleEntry.sectionHeader)
	end)
	ItFunction("SHOULD build a root with no entries for a feed with no groups", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
		ExpectFunction(SearchSduiMapperModule({ groups = {} }, NextEntry).componentInputData).toEqual({ next_page_token = "", entry_map = {}, entry_order = {} })
	end)
	ItFunction("SHOULD carry the feed's paging token on the root", function()
		-- upvalues: SearchSduiMapperModule (upval), NextEntry (upval), ExpectFunction (upval)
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
		}, NextEntry).componentInputData.next_page_token).toBe("token-2")
	end)
end)