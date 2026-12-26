-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local _ = require(script.Parent.DwellTracker)
local _ = require(script.Parent.GameDwellItem)

local function viewArrays()
	return {
		universeIds = {},
		viewUuids = {},
		absPositions = {},
		topicDataPositions = {},
		rowsOnPage = {},
		itemComponentTypes = {},
		adFlags = {},
		sampledStartTimestampsMs = {},
		precedingScanGapsMs = {},
		positionsInRows = {},
		rows = {}
	}
end

local function appendView(p1, View)
	local Item = View.item
	table.insert(p1.universeIds, (tostring(Item.universeId)))
	table.insert(p1.viewUuids, View.uuid)
	table.insert(p1.absPositions, (tostring(Item.cell)))
	table.insert(p1.topicDataPositions, (tostring(Item.rank)))
	table.insert(p1.rowsOnPage, (tostring(Item.rowOnPage)))
	table.insert(p1.itemComponentTypes, Item.componentType)
	table.insert(p1.adFlags, (tostring(Item.adFlag)))
	table.insert(p1.sampledStartTimestampsMs, (tostring(View.startTimestamp)))
	table.insert(p1.precedingScanGapsMs, (tostring(View.precedingGap)))
	table.insert(p1.positionsInRows, (tostring(Item.positionInRow)))
	table.insert(p1.rows, (tostring(Item.row)))
end

local function join(Tbl, List)
	local Copy = table.clone(Tbl)
	
	for i, Value in List do
		Copy[i] = table.concat(Value, ",")
	end
	return Copy
end

return {
	starts = function(p1, List)
		-- upvalues: viewArrays (copy), appendView (copy), join (copy)
		local ViewArraysResult = viewArrays()
		
		for _, Value in List do
			appendView(ViewArraysResult, Value)
		end
		return (join(p1, ViewArraysResult))
	end,
	ends = function(p2, List)
		-- upvalues: viewArrays (copy), appendView (copy), join (copy)
		local ViewArraysResult = viewArrays()
		ViewArraysResult.sampledEndTimestampsMs = {}
		ViewArraysResult.dwellTimesMs = {}
		ViewArraysResult.lastPresentOffsetsMs = {}
		ViewArraysResult.visibleSampleCounts = {}
		ViewArraysResult.maxObservationGapsMs = {}
		ViewArraysResult.endReasons = {}
		
		for _, Value in List do
			local View = Value.view
			appendView(ViewArraysResult, View)
			table.insert(ViewArraysResult.sampledEndTimestampsMs, (tostring(Value.timestamp)))
			table.insert(ViewArraysResult.dwellTimesMs, (tostring(Value.duration)))
			table.insert(ViewArraysResult.lastPresentOffsetsMs, (tostring(View.lastPresent - View.start)))
			table.insert(ViewArraysResult.visibleSampleCounts, (tostring(View.count)))
			table.insert(ViewArraysResult.maxObservationGapsMs, (tostring(View.maxGap)))
			table.insert(ViewArraysResult.endReasons, Value.reason)
		end
		return (join(p2, ViewArraysResult))
	end
}