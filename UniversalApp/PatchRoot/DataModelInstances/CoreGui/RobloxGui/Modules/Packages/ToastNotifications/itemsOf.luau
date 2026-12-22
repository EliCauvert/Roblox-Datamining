return function(p1, p2)
	local List = {}
	local VisualItems = p1.visualItems or {}
	for _, visualItem in VisualItems do
		if visualItem[p2] ~= nil then
			table.insert(List, visualItem[p2])
		end
	end
	return List
end