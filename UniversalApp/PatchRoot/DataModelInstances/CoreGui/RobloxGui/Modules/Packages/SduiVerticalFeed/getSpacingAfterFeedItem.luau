return function(p1, p2, p3: number, p4, p5)
	return if p1 == nil then nil elseif p4 == nil or p5 == nil or p5.isContinuingPreviousSection ~= true then if p2 == 1 and p3 ~= nil and p3 >= 0 then p3 else p1 else p4
end