local _ = script:FindFirstAncestor("OmniFeedSduiMapper").Parent
local SearchSduiLocationsModule = require(script.Parent.SearchSduiLocations)

local function mapTileGroup(p1, p2)
	local Universe_items = {}
	
	for _, _game in p1.games do
		table.insert(Universe_items, { universe_id = tostring(_game.universeId) })
	end
	return {
		roblox_component = p2.tileCarousel,
		title = p1.title,
		sort_id = p1.id,
		primary_sort_id = p1.id,
		link_path = p1.linkPath,
		hide_see_all = if p1.hideSeeAll then "true" else nil,
		universe_items = Universe_items
	}
end

local function mapPillGroup(p3, Sort_position, p4)
	local Follow_up_queries = {}
	
	for Position, query in p3.queries do
		table.insert(Follow_up_queries, { value = query, position = Position })
	end
	return {
		roblox_component = p4.sectionHeader,
		title_text = p3.title
	}, {
		roblox_component = p4.pillFooter,
		sort_id = p3.id,
		sort_position = Sort_position,
		follow_up_queries = Follow_up_queries
	}
end

local function _(p5): string
	return `{p5.id}_header`
end

local _ = function(p5): boolean
	return p5.kind == "tiles" and #p5.games == 0
end

local _ = function(p5, p6): boolean
	return p5[p6.id] == nil and (p6.kind ~= "pills" or p5[`{p6.id}_header`] == nil)
end

return function(p5, p6)
	-- upvalues: SearchSduiLocationsModule (copy), mapPillGroup (copy), mapTileGroup (copy)
	local SearchSduiLocationsModuleEntry = SearchSduiLocationsModule[p6]
	local Entry_map = {}
	local List = {}
	local Count = 0
	
	for _, group in p5.groups do
		if Entry_map[group.id] == nil and (group.kind ~= "pills" or Entry_map[`{group.id}_header`] == nil) and (group.kind ~= "tiles" or #group.games ~= 0) then
			Count += 1
			
			if group.kind == "pills" then
				local HeaderName: string = `{group.id}_header`
				local MapPillGroupResult2
				Entry_map[HeaderName], MapPillGroupResult2 = mapPillGroup(group, Count, SearchSduiLocationsModuleEntry)
				Entry_map[group.id] = MapPillGroupResult2
				table.insert(List, HeaderName)
			else
				Entry_map[group.id] = mapTileGroup(group, SearchSduiLocationsModuleEntry)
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
			next_page_token = p5.nextPageToken or ""
		}
	}
end