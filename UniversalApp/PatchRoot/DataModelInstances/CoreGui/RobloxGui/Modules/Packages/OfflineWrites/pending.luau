local _ = script:FindFirstAncestor("OfflineWrites").Parent

return function(p1, p2)
	return require(script.Parent.getOfflineQueue)().pending(p1, p2)
end