return function(p1, p2, p3, p4)
	return if p1 == nil then nil elseif p2 == "support" and not p3 then if p1.options.withoutSupportSlot == "expanded" and p4 then p2 else nil else p2
end