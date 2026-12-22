local _ = script:FindFirstAncestor("OmniFeedSduiMapper").Parent
local SearchSduiLocationsModule = require(script.Parent.SearchSduiLocations)

local function mapTileGroup(p1, Roblox_component)
	local Universe_items = {}
	
	for _, _game in p1.games do
		table.insert(Universe_items, { universe_id = tostring(_game.universeId) })
	end
	return {
		roblox_component = Roblox_component,
		title = p1.title,
		sort_id = p1.id,
		primary_sort_id = p1.id,
		link_path = p1.linkPath,
		hide_see_all = if p1.hideSeeAll then "true" else nil,
		universe_items = Universe_items
	}
end

local function _(p2, p3, p4)
	local v1: boolean = p2.emphasis and p4 ~= nil
	
	return {
		roblox_component = if v1 then p4 else p3,
		universe_id = tostring(p2.universeId)
	}
end

local _ = function(p2, Roblox_component, Item_position, User_search_session_id)
	return {
		roblox_component = Roblox_component,
		user_id = tostring(p2.userId),
		item_position = Item_position,
		user_search_session_id = User_search_session_id,
		is_previous_username_match = p2.isPreviousUsernameMatch == true or nil
	}
end

local _ = function(p2, Roblox_component)
	local SafetyResource = p2.safetyResource
	
	return {
		roblox_component = Roblox_component,
		text = p2.text,
		moderation_category = if SafetyResource then SafetyResource.moderationCategory else nil,
		text_filter_request_id = if SafetyResource then SafetyResource.textFilterRequestId else nil
	}
end

local function mapPillGroup(p2, Sort_position, Roblox_component, Roblox_component1)
	local Follow_up_queries = {}
	
	for Position, query in p2.queries do
		table.insert(Follow_up_queries, { value = query, position = Position })
	end
	return {
		roblox_component = Roblox_component,
		title_text = p2.title
	}, {
		roblox_component = Roblox_component1,
		sort_id = p2.id,
		sort_position = Sort_position,
		follow_up_queries = Follow_up_queries
	}
end

local _ = function(p3): string
	return `{p3.id}_header`
end

local _ = function(p3): boolean
	return p3.kind == "tiles" and #p3.games == 0
end

local _ = function(p3, p4): boolean
	return p3[p4.id] == nil and (p4.kind ~= "pills" or p3[`{p4.id}_header`] == nil)
end

local _ = function(p3, p4): boolean
	return if p3.kind == "tiles" then p4.tileCarousel ~= nil elseif p3.kind == "pills" then p4.sectionHeader ~= nil and p4.pillFooter ~= nil elseif p3.kind == "game" then p4.gameTile ~= nil elseif p3.kind == "user" then p4.userRow ~= nil else p4.textBanner ~= nil
end

return function(p3, p4)
	-- upvalues: SearchSduiLocationsModule (copy), mapPillGroup (copy), mapTileGroup (copy)
	local SearchSduiLocationsModuleEntry = SearchSduiLocationsModule[p4]
	local Entry_map = {}
	local List = {}
	local Item_position = 0
	
	for _, group in p3.groups do
		if (if group.kind == "tiles" then SearchSduiLocationsModuleEntry.tileCarousel ~= nil elseif group.kind == "pills" then SearchSduiLocationsModuleEntry.sectionHeader ~= nil and SearchSduiLocationsModuleEntry.pillFooter ~= nil elseif group.kind == "game" then SearchSduiLocationsModuleEntry.gameTile ~= nil elseif group.kind == "user" then SearchSduiLocationsModuleEntry.userRow ~= nil else SearchSduiLocationsModuleEntry.textBanner ~= nil) and (Entry_map[group.id] == nil and (group.kind ~= "pills" or Entry_map[`{group.id}_header`] == nil)) and (group.kind ~= "tiles" or #group.games ~= 0) then
			Item_position += 1
			
			if group.kind == "pills" then
				local HeaderName: string = `{group.id}_header`
				local MapPillGroupResult2
				Entry_map[HeaderName], MapPillGroupResult2 = mapPillGroup(group, Item_position, SearchSduiLocationsModuleEntry.sectionHeader, SearchSduiLocationsModuleEntry.pillFooter)
				Entry_map[group.id] = MapPillGroupResult2
				table.insert(List, HeaderName)
			elseif group.kind == "tiles" then
				Entry_map[group.id] = mapTileGroup(group, SearchSduiLocationsModuleEntry.tileCarousel)
			elseif group.kind == "game" then
				local GameTile = SearchSduiLocationsModuleEntry.gameTile
				local EmphasisTile = SearchSduiLocationsModuleEntry.emphasisTile
				local HasEmphasisTile: boolean = group.emphasis and EmphasisTile ~= nil
				Entry_map[group.id] = {
					roblox_component = if HasEmphasisTile then EmphasisTile else GameTile,
					universe_id = tostring(group.universeId)
				}
			elseif group.kind == "user" then
				Entry_map[group.id] = {
					roblox_component = SearchSduiLocationsModuleEntry.userRow,
					user_id = tostring(group.userId),
					item_position = Item_position,
					user_search_session_id = p3.searchId,
					is_previous_username_match = group.isPreviousUsernameMatch == true or nil
				}
			else
				local SafetyResource = group.safetyResource
				Entry_map[group.id] = {
					roblox_component = SearchSduiLocationsModuleEntry.textBanner,
					text = group.text,
					moderation_category = if SafetyResource then SafetyResource.moderationCategory else nil,
					text_filter_request_id = if SafetyResource then SafetyResource.textFilterRequestId else nil
				}
			end
			table.insert(List, group.id)
		end
	end
	return {
		robloxComponentType = SearchSduiLocationsModuleEntry.rootComponentType,
		identifier = SearchSduiLocationsModuleEntry.identifier,
		componentInputData = {
			entry_map = Entry_map,
			entry_order = List,
			next_page_token = p3.nextPageToken or "",
			pagination_method = p3.paginationMethod,
			search_session_id = p3.searchId,
			search_query = p3.searchQuery,
			config_key = p3.configKey,
			surface_key = p3.surfaceKey
		}
	}
end