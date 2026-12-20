return function(p1)
	return {
		count = #p1,
		at = function(p2)
			-- upvalues: p1 (copy)
			return p1[p2]
		end
	}
end