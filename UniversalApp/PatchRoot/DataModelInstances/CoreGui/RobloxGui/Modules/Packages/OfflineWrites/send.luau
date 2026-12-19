local _ = script:FindFirstAncestor("OfflineWrites").Parent

return function(p1, p2, p3, p4, p5)
	return require(script.Parent.getOfflineQueue)().send(p1, p2, p3, p4, p5)
end