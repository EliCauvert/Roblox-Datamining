return function(p1, p2, p3)
	return (pcall(function()
		-- upvalues: p1 (copy), p3 (copy), p2 (copy)
		p1.UsageType = p3 or (if p2 then "continuous" else "dictation")
	end))
end