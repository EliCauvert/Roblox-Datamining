local _ = script:FindFirstAncestor("SduiBuilder").Parent

return function(p1, p2, p3)
	return (require(script.Parent.SduiParsers).safeParseBoolean(p1, p2, p3))
end