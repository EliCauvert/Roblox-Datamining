local SduiBuilderRouteInfoByContext = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.HostScope).declare("SduiBuilder.routeInfoByContext", function()
	return (setmetatable({}, { __mode = "k" }))
end)

local function routeInfoWithEntry(p1, Entry)
	-- upvalues: SduiBuilderRouteInfoByContext (copy)
	local GetResultEntry = SduiBuilderRouteInfoByContext.get()[p1]
	
	return if GetResultEntry == nil then table.freeze({
		route = table.freeze({
			appPage = p1.appPage,
			routeName = p1.routeName or p1.appPage,
			configKey = p1.configKey or p1.appPage,
			surfaceKey = p1.appPage,
			localAnalyticsData = table.freeze({})
		}),
		pageData = table.freeze({}),
		entry = Entry
	}) else table.freeze({
		route = GetResultEntry.route,
		pageData = GetResultEntry.pageData,
		entry = Entry
	})
end

return table.freeze({
	freeze = function(Tbl, p1)
		-- upvalues: SduiBuilderRouteInfoByContext (copy)
		local Frozen = table.freeze(Tbl)
		SduiBuilderRouteInfoByContext.get()[Frozen] = p1
		
		return Frozen
	end,
	derive = function(Tbl, p1)
		-- upvalues: SduiBuilderRouteInfoByContext (copy)
		local Copy = table.clone(Tbl)
		
		if p1.dependencies ~= nil then
			Copy.dependencies = p1.dependencies
		end
		local Frozen = table.freeze(Copy)
		SduiBuilderRouteInfoByContext.get()[Frozen] = SduiBuilderRouteInfoByContext.get()[Tbl]
		
		return Frozen
	end,
	linkEntry = function(Tbl, p1)
		-- upvalues: routeInfoWithEntry (copy), SduiBuilderRouteInfoByContext (copy)
		local Frozen = table.freeze((table.clone(Tbl)))
		SduiBuilderRouteInfoByContext.get()[Frozen] = routeInfoWithEntry(Tbl, p1)
		
		return Frozen
	end,
	routeInfoWithEntry = routeInfoWithEntry,
	routeInfoOf = function(p1)
		-- upvalues: SduiBuilderRouteInfoByContext (copy)
		return SduiBuilderRouteInfoByContext.get()[p1]
	end
})