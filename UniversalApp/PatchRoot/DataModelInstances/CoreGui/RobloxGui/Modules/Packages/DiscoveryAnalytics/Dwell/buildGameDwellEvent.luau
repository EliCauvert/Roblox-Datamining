local _ = script:FindFirstAncestor("DiscoveryAnalytics").Parent

local function joined(List, Callback): string
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, Callback(value))
	end
	return table.concat(List1, ",")
end

local function starts(p1, p2)
	-- upvalues: joined (copy)
	return {
		gameSetTypeId = p1.gameSetTypeId,
		sortPos = p1.sortPos,
		collectionComponentType = p1.collectionComponentType,
		measurementVersion = p1.measurementVersion,
		scanDebounceMs = p1.scanDebounceMs,
		collectionItemSize = p1.collectionItemSize,
		universeIds = joined(p2, function(p3): string
			return (tostring(p3.item.universeId))
		end),
		viewUuids = joined(p2, function(p3)
			return p3.uuid
		end),
		absPositions = joined(p2, function(p3): string
			return (tostring(p3.item.cell))
		end),
		topicDataPositions = joined(p2, function(p3): string
			return (tostring(p3.item.rank))
		end),
		rowsOnPage = joined(p2, function(p3): string
			return (tostring(p3.item.rowOnPage))
		end),
		itemComponentTypes = joined(p2, function(p3)
			return p3.item.componentType
		end),
		adFlags = joined(p2, function(p3): string
			return (tostring(p3.item.adFlag))
		end),
		sampledStartTimestampsMs = joined(p2, function(p3): string
			return (tostring(p3.startTimestamp))
		end),
		precedingScanGapsMs = joined(p2, function(p3): string
			return (tostring(p3.precedingGap))
		end),
		positionsInRows = joined(p2, function(p3): string
			return (tostring(p3.item.positionInRow))
		end),
		rows = joined(p2, function(p3): string
			return (tostring(p3.item.row))
		end)
	}
end

return table.freeze({
	starts = starts,
	ends = function(p1, List)
		-- upvalues: starts (copy)
		local List1 = {}
		
		for _, value in List do
			table.insert(List1, value.view)
		end
		local function endJoined(Callback): string
			-- upvalues: List (copy)
			local List1 = {}
			
			for _, value in List do
				table.insert(List1, Callback(value))
			end
			return table.concat(List1, ",")
		end
		
		local StartsResult = starts(p1, List1)
		
		return {
			gameSetTypeId = StartsResult.gameSetTypeId,
			sortPos = StartsResult.sortPos,
			collectionComponentType = StartsResult.collectionComponentType,
			measurementVersion = StartsResult.measurementVersion,
			scanDebounceMs = StartsResult.scanDebounceMs,
			collectionItemSize = StartsResult.collectionItemSize,
			universeIds = StartsResult.universeIds,
			viewUuids = StartsResult.viewUuids,
			absPositions = StartsResult.absPositions,
			topicDataPositions = StartsResult.topicDataPositions,
			rowsOnPage = StartsResult.rowsOnPage,
			itemComponentTypes = StartsResult.itemComponentTypes,
			adFlags = StartsResult.adFlags,
			sampledStartTimestampsMs = StartsResult.sampledStartTimestampsMs,
			precedingScanGapsMs = StartsResult.precedingScanGapsMs,
			positionsInRows = StartsResult.positionsInRows,
			rows = StartsResult.rows,
			sampledEndTimestampsMs = endJoined(function(p2): string
				return (tostring(p2.timestamp))
			end),
			dwellTimesMs = endJoined(function(p2): string
				return (tostring(p2.duration))
			end),
			lastPresentOffsetsMs = endJoined(function(p2): string
				return (tostring(p2.view.lastPresent - p2.view.start))
			end),
			visibleSampleCounts = endJoined(function(p2): string
				return (tostring(p2.view.count))
			end),
			maxObservationGapsMs = endJoined(function(p2): string
				return (tostring(p2.view.maxGap))
			end),
			endReasons = endJoined(function(p2)
				return p2.reason
			end)
		}
	end
})