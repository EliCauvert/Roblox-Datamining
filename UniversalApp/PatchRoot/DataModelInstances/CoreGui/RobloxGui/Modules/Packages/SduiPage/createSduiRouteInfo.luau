return function(Route, DataUpdatedTimestamp, DataVersion, Callback)
	return table.freeze((setmetatable({
		entry = nil,
		route = Route,
		pageData = table.freeze({
			dataUpdatedTimestamp = DataUpdatedTimestamp,
			dataVersion = DataVersion
		})
	}, {
		__index = function(_, p1)
			-- upvalues: Callback (copy)
			return if p1 == "entry" and Callback then Callback() else nil
		end
	})))
end