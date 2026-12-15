return function(p1, p2): boolean
	return p2 == nil or p2.Value ~= 1 or (p1 == nil or p1.IsDefaultTextChannel == true)
end