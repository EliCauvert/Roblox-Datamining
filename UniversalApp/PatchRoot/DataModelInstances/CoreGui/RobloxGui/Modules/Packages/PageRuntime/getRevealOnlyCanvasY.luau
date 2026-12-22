return function(p1, p2, p3, p4, p5)
	if p4 <= p1 and p1 + p2 <= p4 + p5 then
		return nil
	else
		local v1 = p3 + (p1 - p4) - (p5 - p2) / 2
		
		return if math.abs(v1 - p3) < 1 then nil else v1
	end
end