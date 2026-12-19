return {
	default = function(p1, p2, p3): string
		return ("%s %s%s"):format(tostring(p2), p1, if p2 == 1 then "" else p3)
	end
}