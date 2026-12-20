local CollectionLayoutGridDiagnostics = require(script:FindFirstAncestor("CollectionLayout").Parent.Host.hostScoped)("CollectionLayout.gridDiagnostics", function(_)
	local config = { sink = nil, dispose = function() end }
	
	function config.dispose()
		-- upvalues: config (copy)
		config.sink = nil
	end
	
	return config
end)

return {
	setGridDiagnostics = function(Sink)
		-- upvalues: CollectionLayoutGridDiagnostics (copy)
		CollectionLayoutGridDiagnostics.get().sink = Sink
	end,
	getGridDiagnostics = function()
		-- upvalues: CollectionLayoutGridDiagnostics (copy)
		return CollectionLayoutGridDiagnostics.get().sink
	end
}