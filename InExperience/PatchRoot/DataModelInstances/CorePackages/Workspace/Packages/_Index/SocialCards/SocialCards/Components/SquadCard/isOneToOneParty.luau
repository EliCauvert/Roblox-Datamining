return function(List, p1, Entry): boolean
	if Entry == nil or #Entry ~= 1 then
		return false
	end
	local Text = tostring(Entry[1])
	
	for _, value in List do
		local Text1 = tostring(value)
		
		if Text1 ~= p1 and Text1 ~= Text then
			return false
		end
	end
	return true
end