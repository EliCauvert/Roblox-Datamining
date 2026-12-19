return function(p1, p2)
	return require(script.Parent.getOfflineQueue)().observeSettled(p1, p2)
end