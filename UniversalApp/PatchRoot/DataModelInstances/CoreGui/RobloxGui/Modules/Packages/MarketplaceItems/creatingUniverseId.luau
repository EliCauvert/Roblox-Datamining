local _ = script:FindFirstAncestor("MarketplaceItems").Parent

return function(p1)
	local DataFunction = p1.data
	
	return function(p2)
		-- upvalues: DataFunction (copy)
		local DataResult = DataFunction(p2)
		local CreatingUniverseId = if DataResult then DataResult.creatingUniverseId else nil
		
		return if typeof(CreatingUniverseId) == "number" then tostring(CreatingUniverseId) elseif typeof(CreatingUniverseId) == "string" and CreatingUniverseId ~= "" then CreatingUniverseId else nil
	end
end