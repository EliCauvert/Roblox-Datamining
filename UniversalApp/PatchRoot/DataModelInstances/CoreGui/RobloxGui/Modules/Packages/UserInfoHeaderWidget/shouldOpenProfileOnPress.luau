local _ = script:FindFirstAncestor("UserInfoHeaderWidget").Parent

return function(p1, p2): boolean
	return p1.getDevice(p2) ~= "Console"
end