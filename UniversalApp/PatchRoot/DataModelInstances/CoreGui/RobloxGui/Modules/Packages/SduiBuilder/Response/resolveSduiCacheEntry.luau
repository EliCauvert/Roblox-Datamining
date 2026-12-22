return function(List, p1, p2)
	if not List then
		return nil
	end
	local Entry = List[p2 or p1]
	
	if Entry then
		return Entry
	end
	if p2 ~= nil then
		return nil
	end
	local v1 = nil
	
	for _, value in List do
		if v1 ~= nil then
			return nil
		end
		v1 = value
	end
	return v1
end