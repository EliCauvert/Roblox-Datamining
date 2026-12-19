local FreezeFunction = require(script:FindFirstAncestor("SduiPage").Parent.SduiBuilder.sduiContextRouteInfo).freeze

return function(p1, DataUpdatedTimestamp, p2, p3, Tbl, VideoPlaybackContext)
	-- upvalues: FreezeFunction (copy)
	local Dependencies = Tbl
	
	if Tbl and not table.isfrozen(Tbl) then
		local Copy = table.clone(Tbl)
		Dependencies = Copy
		table.freeze(Copy)
	end
	return FreezeFunction({
		dependencies = Dependencies,
		appPage = p1.appPage,
		routeName = p1.routeName,
		dataUpdatedTimestamp = DataUpdatedTimestamp,
		configKey = p1.configKey,
		videoPlaybackContext = VideoPlaybackContext
	}, require(script.Parent.createSduiRouteInfo)(p1, DataUpdatedTimestamp, p2, function()
		-- upvalues: p3 (copy)
		return p3
	end))
end