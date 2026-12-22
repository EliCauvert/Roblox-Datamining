local SearchPeoplePage = script:FindFirstAncestor("SearchPeoplePage")
local Parent = SearchPeoplePage.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchPeoplePageDefinitionModule = require(SearchPeoplePage.Generated.SearchPeoplePageDefinition)
local SearchPeoplePagePageExtensionsModule = require(SearchPeoplePage.SearchPeoplePagePageExtensions)
local DISPLAYLOCATIONSEARCHPEOPLETAB = require(Parent.OmniFeedSduiMapper.SearchSduiLocations).DISPLAY_LOCATION_SEARCH_PEOPLE_TAB
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEach)

local function user(ContentId, p1)
	local config = {
		contentType = "User",
		contentId = ContentId,
		username = `user{ContentId}`,
		displayName = `User {ContentId}`
	}
	local P1 = p1 or {}
	for i, value in P1 do
		config[i] = value
	end
	return config
end

local function userGroup(...)
	return {
		contentGroupType = "User",
		topicId = "1",
		contents = { ... }
	}
end

local function textGroup(Name, SafetyResource)
	return {
		contentGroupType = "Text",
		topicId = "HotlineSearchText",
		contents = {
			{
				contentType = "Text",
				name = Name,
				safetyResource = SafetyResource
			}
		}
	}
end

local function _(p2)
	-- upvalues: SearchPeoplePagePageExtensionsModule (copy)
	return SearchPeoplePagePageExtensionsModule.buildEntry(function()
		-- upvalues: p2 (copy)
		return p2
	end, {
		playersSearchUuid = "players-uuid",
		searchKeyword = "builder"
	})
end

DescribeFunction("People tab response", function()
	-- upvalues: ItFunction (copy), Callback (copy), userGroup (copy), user (copy), SearchPeoplePagePageExtensionsModule (copy), ExpectFunction (copy), DISPLAYLOCATIONSEARCHPEOPLETAB (copy), textGroup (copy), SearchPeoplePageDefinitionModule (copy)
	ItFunction("SHOULD show one row per user in response order, each naming its user", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval), DISPLAYLOCATIONSEARCHPEOPLETAB (upval)
		Callback()
		local config = {
			searchResults = { userGroup(user(7), user(3), (user(9))) }
		}
		local Entry = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		})
		local ComponentInputData = Entry.componentInputData
		ExpectFunction(Entry.robloxComponentType).toBe(DISPLAYLOCATIONSEARCHPEOPLETAB.rootComponentType)
		ExpectFunction(#ComponentInputData.entry_order).toBe(3)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].user_id).toBe("7")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].user_id).toBe("3")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[3]].user_id).toBe("9")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].roblox_component).toBe(DISPLAYLOCATIONSEARCHPEOPLETAB.userRow)
	end)
	ItFunction("SHOULD carry a previous-username match from the response to the user row", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			searchResults = {
				userGroup(user(7, { isPreviousUsernameMatch = true }), user(3, { isPreviousUsernameMatch = "yes" }), (user(9)))
			}
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].is_previous_username_match).toBe(true)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].is_previous_username_match).toBeNil()
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[3]].is_previous_username_match).toBeNil()
	end)
	ItFunction("SHOULD drop a user that fails to decode and keep the others in order", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			searchResults = {
				userGroup(user(1), user(2, { contentId = "2" }), user(3, { username = false }), user(4, { displayName = false }), user(5, { contentType = "Game" }), (user(6)))
			}
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(2)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].user_id).toBe("1")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[2]].user_id).toBe("6")
	end)
	ItFunction("SHOULD show the hotline banner alone, with no rows and no cursor, when the first group is Text", function()
		-- upvalues: Callback (upval), textGroup (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			nextPageToken = "more",
			paginationMethod = "Button",
			searchResults = {
				textGroup("Help is available", {
					moderationCategory = "SelfHarm",
					textFilterRequestId = "req-1"
				}),
				userGroup((user(1)))
			}
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(1)
		local Entry = ComponentInputData.entry_map[ComponentInputData.entry_order[1]]
		ExpectFunction(Entry.text).toBe("Help is available")
		ExpectFunction(Entry.moderation_category).toBe("SelfHarm")
		ExpectFunction(Entry.text_filter_request_id).toBe("req-1")
		ExpectFunction(ComponentInputData.next_page_token).toBe("")
	end)
	ItFunction("SHOULD show nothing and keep no cursor for a Text first group with no banner", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			nextPageToken = "more",
			paginationMethod = "Button",
			searchResults = {
				{ contentGroupType = "Text", contents = {} },
				userGroup((user(1)))
			}
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(0)
		ExpectFunction(ComponentInputData.next_page_token).toBe("")
		ExpectFunction(ComponentInputData.pagination_method).toBeNil()
	end)
	ItFunction("SHOULD show no banner, and keep no cursor, for a Text first group of another topic or non-Text content", function()
		-- upvalues: Callback (upval), textGroup (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local OtherTopic = textGroup("Other topic")
		OtherTopic.topicId = "SomethingElse"
		local NotText = textGroup("Not text")
		NotText.contents[1].contentType = "Game"
		
		for _, value in { OtherTopic, NotText } do
			local config = {
				nextPageToken = "more",
				paginationMethod = "Button",
				searchResults = { value, userGroup((user(1))) }
			}
			local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
				-- upvalues: config (copy)
				return config
			end, {
				playersSearchUuid = "players-uuid",
				searchKeyword = "builder"
			}).componentInputData
			ExpectFunction(#ComponentInputData.entry_order).toBe(0)
			ExpectFunction(ComponentInputData.next_page_token).toBe("")
			ExpectFunction(ComponentInputData.pagination_method).toBeNil()
		end
	end)
	ItFunction("SHOULD keep a repeated user once per response position, as lua-apps does", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			searchResults = { userGroup(user(7), user(3), (user(7))) }
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(3)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].user_id).toBe("7")
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[3]].user_id).toBe("7")
	end)
	ItFunction("SHOULD read only the first group, as lua-apps does: a later group shows nothing", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), textGroup (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			searchResults = {
				userGroup((user(1))),
				textGroup("Later"),
				userGroup((user(2)))
			}
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(1)
		ExpectFunction(ComponentInputData.entry_map[ComponentInputData.entry_order[1]].user_id).toBe("1")
	end)
	ItFunction("SHOULD carry the response's token and pagination method, and no token when it is empty", function()
		-- upvalues: Callback (upval), userGroup (upval), user (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = {
			nextPageToken = "page-2",
			paginationMethod = "Button",
			searchResults = { userGroup((user(1))) }
		}
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		local config1 = {
			nextPageToken = "",
			paginationMethod = "Scroll",
			searchResults = { userGroup((user(1))) }
		}
		local ComponentInputData1 = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config1 (copy)
			return config1
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(ComponentInputData.next_page_token).toBe("page-2")
		ExpectFunction(ComponentInputData.pagination_method).toBe("Button")
		ExpectFunction(ComponentInputData1.next_page_token).toBe("")
		ExpectFunction(ComponentInputData1.pagination_method).toBe("Scroll")
	end)
	ItFunction("SHOULD build an empty root that keeps the cursor and method for a response with no searchResults", function()
		-- upvalues: Callback (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = { nextPageToken = "x", paginationMethod = "Button" }
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData
		ExpectFunction(#ComponentInputData.entry_order).toBe(0)
		ExpectFunction(ComponentInputData.next_page_token).toBe("x")
		ExpectFunction(ComponentInputData.pagination_method).toBe("Button")
	end)
	ItFunction("SHOULD name this page's data key, surface and search on the root for the shared template's refresh", function()
		-- upvalues: Callback (upval), SearchPeoplePagePageExtensionsModule (upval), userGroup (upval), user (upval), ExpectFunction (upval), SearchPeoplePageDefinitionModule (upval)
		Callback()
		local ComponentInputData = SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: userGroup (upval), user (upval)
			return { searchResults = { userGroup((user(7))) } }
		end, { playersSearchUuid = "p1", searchKeyword = "help" }).componentInputData
		ExpectFunction(ComponentInputData.config_key).toBe(SearchPeoplePagePageExtensionsModule.dataKey({ playersSearchUuid = "p1", searchKeyword = "help" }))
		ExpectFunction(ComponentInputData.surface_key).toBe(SearchPeoplePageDefinitionModule.sduiPage.surfaceKey)
		ExpectFunction(ComponentInputData.search_session_id).toBe("p1")
		ExpectFunction(ComponentInputData.search_query).toBe("help")
	end)
	ItFunction("SHOULD give no entry when the response body is missing", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), SearchPeoplePagePageExtensionsModule (upval)
		Callback()
		ExpectFunction(SearchPeoplePagePageExtensionsModule.buildEntry(function()
			return nil
		end, {})).toBeNil()
	end)
	ItFunction("SHOULD build an empty root for a response with no users", function()
		-- upvalues: Callback (upval), SearchPeoplePagePageExtensionsModule (upval), ExpectFunction (upval)
		Callback()
		local config = { searchResults = {} }
		ExpectFunction(#SearchPeoplePagePageExtensionsModule.buildEntry(function()
			-- upvalues: config (copy)
			return config
		end, {
			playersSearchUuid = "players-uuid",
			searchKeyword = "builder"
		}).componentInputData.entry_order).toBe(0)
	end)
end)
DescribeFunction("People tab keyword rule", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SearchPeoplePagePageExtensionsModule (copy)
	ItFunction("SHOULD send no request for a keyword under three characters, counting characters and not bytes", function()
		-- upvalues: ExpectFunction (upval), SearchPeoplePagePageExtensionsModule (upval)
		ExpectFunction(SearchPeoplePagePageExtensionsModule.isStub({ searchKeyword = "" })).toBe(true)
		ExpectFunction(SearchPeoplePagePageExtensionsModule.isStub({ searchKeyword = "ab" })).toBe(true)
		ExpectFunction(SearchPeoplePagePageExtensionsModule.isStub({ searchKeyword = "日本" })).toBe(true)
	end)
	ItFunction("SHOULD send the request for a keyword of three characters or more", function()
		-- upvalues: ExpectFunction (upval), SearchPeoplePagePageExtensionsModule (upval)
		ExpectFunction(SearchPeoplePagePageExtensionsModule.isStub({ searchKeyword = "abc" })).toBe(false)
		ExpectFunction(SearchPeoplePagePageExtensionsModule.isStub({ searchKeyword = "日本語" })).toBe(false)
	end)
end)
DescribeFunction("People tab empty state", function()
	-- upvalues: DescribeFunction (copy), SearchPeoplePagePageExtensionsModule (copy), DISPLAYLOCATIONSEARCHPEOPLETAB (copy), ItFunction (copy), ExpectFunction (copy)
	DescribeFunction("isEmpty", function()
		-- upvalues: SearchPeoplePagePageExtensionsModule (upval), DISPLAYLOCATIONSEARCHPEOPLETAB (upval), ItFunction (upval), ExpectFunction (upval)
		local function emptyFor(p2)
			-- upvalues: SearchPeoplePagePageExtensionsModule (upval), DISPLAYLOCATIONSEARCHPEOPLETAB (upval)
			return SearchPeoplePagePageExtensionsModule.isEmpty(function(Identifier)
				-- upvalues: DISPLAYLOCATIONSEARCHPEOPLETAB (upval), p2 (copy)
				return if Identifier == DISPLAYLOCATIONSEARCHPEOPLETAB.identifier then p2 else nil
			end)
		end
		
		ItFunction("SHOULD not be empty before the page has built its feed", function()
			-- upvalues: ExpectFunction (upval), emptyFor (copy)
			ExpectFunction(emptyFor(nil)).toBe(false)
		end)
		ItFunction("SHOULD be empty for a response with no row to show, and not for one with a row", function()
			-- upvalues: ExpectFunction (upval), emptyFor (copy)
			ExpectFunction(emptyFor({ entry_order = {}, entry_map = {} })).toBe(true)
			ExpectFunction(emptyFor({ entry_order = { "user_1" }, entry_map = { user_1 = {} } })).toBe(false)
		end)
	end)
end)