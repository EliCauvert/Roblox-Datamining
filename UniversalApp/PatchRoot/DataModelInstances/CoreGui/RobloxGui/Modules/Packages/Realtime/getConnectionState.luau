local _ = script:FindFirstAncestor("Realtime").Parent

return function(p1)
	return require(script.Parent.Connection.getRealtime)().getConnectionState(p1)
end