return table.freeze({
	table.freeze({
		domain = "GameDwell",
		load = function()
			return require(script.Parent.GameDwellTelemetry)
		end,
		events = table.freeze({
			gameDwellEnd = table.freeze({
				eventName = "gameDwellEnd",
				trigger = "timer",
				fields = table.freeze({
					absPositions = "string",
					adFlags = "string",
					collectionComponentType = "string",
					collectionItemSize = "string?",
					dwellTimesMs = "string",
					endReasons = "string",
					gameSetTypeId = "string",
					itemComponentTypes = "string",
					lastPresentOffsetsMs = "string",
					maxObservationGapsMs = "string",
					measurementVersion = "number",
					positionsInRows = "string",
					precedingScanGapsMs = "string",
					rows = "string",
					rowsOnPage = "string",
					sampledEndTimestampsMs = "string",
					sampledStartTimestampsMs = "string",
					scanDebounceMs = "number",
					sortPos = "number",
					topicDataPositions = "string",
					universeIds = "string",
					viewUuids = "string",
					visibleSampleCounts = "string"
				})
			}),
			gameDwellStart = table.freeze({
				eventName = "gameDwellStart",
				trigger = "timer",
				fields = table.freeze({
					absPositions = "string",
					adFlags = "string",
					collectionComponentType = "string",
					collectionItemSize = "string?",
					gameSetTypeId = "string",
					itemComponentTypes = "string",
					measurementVersion = "number",
					positionsInRows = "string",
					precedingScanGapsMs = "string",
					rows = "string",
					rowsOnPage = "string",
					sampledStartTimestampsMs = "string",
					scanDebounceMs = "number",
					sortPos = "number",
					topicDataPositions = "string",
					universeIds = "string",
					viewUuids = "string"
				})
			})
		})
	})
})